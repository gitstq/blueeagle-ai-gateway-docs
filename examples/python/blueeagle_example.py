"""
蓝鹰AI网关 Python SDK 示例
BlueEagle AI Gateway Python SDK Examples

使用前请先安装: pip install openai
"""

from openai import OpenAI

# ============================================
# 配置 - Configuration
# ============================================

# 方式1: 环境变量 (推荐 / Recommended)
# export BLUEEAGLE_API_KEY="your-api-key"

# 方式2: 直接配置 (仅用于测试 / For testing only)
BLUEEAGLE_API_KEY = "YOUR_API_KEY_HERE"
BLUEEAGLE_BASE_URL = "https://ahg.codes/v1"

# 创建客户端 - Create client
client = OpenAI(
    api_key=BLUEEAGLE_API_KEY,
    base_url=BLUEEAGLE_BASE_URL,
    timeout=60.0,
    max_retries=3,
)


# ============================================
# 示例1: 基础对话 - Basic Chat
# ============================================

def basic_chat():
    """基础对话示例"""
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "你是一个有用的AI助手。"},
            {"role": "user", "content": "请用Python写一个快速排序算法。"}
        ],
        temperature=0.7,
        max_tokens=1000,
    )
    
    print("=" * 50)
    print("基础对话结果:")
    print("=" * 50)
    print(response.choices[0].message.content)
    return response


# ============================================
# 示例2: 流式输出 - Streaming Response
# ============================================

def streaming_chat():
    """流式输出示例"""
    print("\n" + "=" * 50)
    print("流式输出示例:")
    print("=" * 50)
    
    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "用三句话解释什么是人工智能。"}
        ],
        stream=True,
    )
    
    full_response = ""
    for chunk in stream:
        if chunk.choices[0].delta.content:
            content = chunk.choices[0].delta.content
            print(content, end="", flush=True)
            full_response += content
    
    print("\n")
    return full_response


# ============================================
# 示例3: 使用 Claude 模型
# ============================================

def claude_chat():
    """使用 Claude 模型的示例"""
    response = client.chat.completions.create(
        model="claude-3-5-sonnet-20240620",
        messages=[
            {"role": "user", "content": "你好，请介绍一下你自己。"}
        ],
        max_tokens=500,
    )
    
    print("\n" + "=" * 50)
    print("Claude 模型响应:")
    print("=" * 50)
    print(response.choices[0].message.content)
    return response


# ============================================
# 示例4: 使用 Gemini 模型
# ============================================

def gemini_chat():
    """使用 Gemini 模型的示例"""
    response = client.chat.completions.create(
        model="gemini-pro",
        messages=[
            {"role": "user", "content": "你好，请介绍一下你自己。"}
        ],
        max_tokens=500,
    )
    
    print("\n" + "=" * 50)
    print("Gemini 模型响应:")
    print("=" * 50)
    print(response.choices[0].message.content)
    return response


# ============================================
# 示例5: 多轮对话 - Multi-turn Conversation
# ============================================

def multi_turn_chat():
    """多轮对话示例"""
    messages = [
        {"role": "system", "content": "你是一个专业的Python编程导师。"},
        {"role": "user", "content": "什么是装饰器？"},
    ]
    
    # 第一轮对话
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=messages,
    )
    
    assistant_message = response.choices[0].message.content
    print("\n" + "=" * 50)
    print("第一轮对话:")
    print("=" * 50)
    print(f"用户: {messages[1]['content']}")
    print(f"助手: {assistant_message}")
    
    # 添加助手回复到对话历史
    messages.append({"role": "assistant", "content": assistant_message})
    
    # 第二轮对话
    messages.append({"role": "user", "content": "能给个实际的例子吗？"})
    
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=messages,
    )
    
    print("\n" + "=" * 50)
    print("第二轮对话:")
    print("=" * 50)
    print(f"用户: {messages[-1]['content']}")
    print(f"助手: {response.choices[0].message.content}")
    
    return response


# ============================================
# 示例6: Function Calling
# ============================================

def function_calling():
    """函数调用示例"""
    tools = [
        {
            "type": "function",
            "function": {
                "name": "get_weather",
                "description": "获取指定城市的天气",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "city": {
                            "type": "string",
                            "description": "城市名称",
                        }
                    },
                    "required": ["city"],
                },
            }
        }
    ]
    
    messages = [
        {"role": "user", "content": "北京今天天气怎么样？"}
    ]
    
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=messages,
        tools=tools,
    )
    
    print("\n" + "=" * 50)
    print("函数调用示例:")
    print("=" * 50)
    print(f"用户: {messages[0]['content']}")
    print(f"助手: {response.choices[0].message}")
    
    return response


# ============================================
# 示例7: 图像处理 - Vision
# ============================================

def vision_example():
    """视觉识别示例 (GPT-4o with Vision)"""
    # 注意: 需要提供有效的图片URL或base64编码
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {
                "role": "user",
                "content": [
                    {
                        "type": "text",
                        "text": "这张图片里有什么？"
                    },
                    {
                        "type": "image_url",
                        "image_url": {
                            "url": "https://example.com/image.jpg"
                        }
                    }
                ]
            }
        ],
        max_tokens=300,
    )
    
    print("\n" + "=" * 50)
    print("视觉识别示例:")
    print("=" * 50)
    print(response.choices[0].message.content)
    
    return response


# ============================================
# 示例8: Token 使用统计
# ============================================

def usage_stats():
    """获取 Token 使用统计"""
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "Hello!"}
        ],
        max_tokens=10,
    )
    
    print("\n" + "=" * 50)
    print("Token 使用统计:")
    print("=" * 50)
    print(f"模型: {response.model}")
    print(f"Prompt Tokens: {response.usage.prompt_tokens}")
    print(f"Completion Tokens: {response.usage.completion_tokens}")
    print(f"总 Tokens: {response.usage.total_tokens}")
    
    return response


# ============================================
# 主函数 - Main
# ============================================

if __name__ == "__main__":
    print("🚀 蓝鹰AI网关 Python SDK 示例")
    print("=" * 50)
    
    # 运行示例
    try:
        basic_chat()
        streaming_chat()
        usage_stats()
        # claude_chat()  # 取消注释以测试 Claude
        # gemini_chat()  # 取消注释以测试 Gemini
        # multi_turn_chat()  # 取消注释以测试多轮对话
        # function_calling()  # 取消注释以测试函数调用
        
    except Exception as e:
        print(f"\n❌ 错误: {e}")
        print("\n请确保已经:")
        print("1. 设置了 BLUEEAGLE_API_KEY")
        print("2. 安装了依赖: pip install openai")
        print("3. 网络连接正常")
