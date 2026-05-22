#!/bin/bash
# ============================================
# 蓝鹰AI网关 curl 示例脚本
# BlueEagle AI Gateway curl Examples
# ============================================

# 配置 - Configuration
BLUEEAGLE_API_KEY="${BLUEEAGLE_API_KEY:-YOUR_API_KEY_HERE}"
BLUEEAGLE_BASE_URL="https://ahg.codes/v1"

# 颜色输出 - Color output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  蓝鹰AI网关 curl 示例脚本${NC}"
echo -e "${BLUE}  BlueEagle AI Gateway curl Examples${NC}"
echo -e "${BLUE}================================================${NC}\n"

# 检查 API Key
if [ "$BLUEEAGLE_API_KEY" = "YOUR_API_KEY_HERE" ]; then
    echo -e "${RED}❌ 请先设置 BLUEEAGLE_API_KEY 环境变量${NC}"
    echo -e "${YELLOW}  export BLUEEAGLE_API_KEY=\"your-api-key\"${NC}"
    exit 1
fi


# ============================================
# 示例1: 基础对话 - Basic Chat
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例1: 基础对话 (Basic Chat)${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "curl -X POST ${BLUEEAGLE_BASE_URL}/chat/completions \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -H 'Authorization: Bearer ${BLUEEAGLE_API_KEY:0:10}...' \\"
echo "  -d '{\"model\": \"gpt-4o\", \"messages\": [{\"role\": \"user\", \"content\": \"Hello!\"}]}'"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "Hello!"
      }
    ],
    "max_tokens": 50
  }' | jq '.'

echo ""


# ============================================
# 示例2: 带系统提示的对话
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例2: 带系统提示的对话${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "使用系统提示让AI扮演一个翻译助手"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "system",
        "content": "你是一个专业的翻译助手，请将用户输入翻译成英文。"
      },
      {
        "role": "user",
        "content": "人工智能正在改变世界。"
      }
    ],
    "max_tokens": 100
  }' | jq '.'

echo ""


# ============================================
# 示例3: 使用 Claude 模型
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例3: 使用 Claude 模型${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "使用 Claude 3.5 Sonnet 模型"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "claude-3-5-sonnet-20240620",
    "messages": [
      {
        "role": "user",
        "content": "你好，请用一句话介绍你自己。"
      }
    ],
    "max_tokens": 100
  }' | jq '.'

echo ""


# ============================================
# 示例4: 使用 Gemini 模型
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例4: 使用 Gemini 模型${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "使用 Gemini Pro 模型"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "gemini-pro",
    "messages": [
      {
        "role": "user",
        "content": "你好，请用一句话介绍你自己。"
      }
    ],
    "max_tokens": 100
  }' | jq '.'

echo ""


# ============================================
# 示例5: 流式输出 - Streaming
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例5: 流式输出 (Streaming)${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "使用流式输出模式"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "数到5。"
      }
    ],
    "stream": true,
    "max_tokens": 50
  }'

echo -e "\n${GREEN}流式输出完成${NC}"


# ============================================
# 示例6: 多轮对话
# ============================================

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}  示例6: 多轮对话 (Multi-turn)${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "发送多轮对话上下文"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "system",
        "content": "你是一个专业的Python编程导师。"
      },
      {
        "role": "user",
        "content": "什么是装饰器？"
      },
      {
        "role": "assistant",
        "content": "装饰器是Python中一种特殊的语法糖，用于修改函数或类的行为。简单来说，装饰器允许你在不修改原函数代码的情况下，给函数添加额外的功能。"
      },
      {
        "role": "user",
        "content": "能给个实际的例子吗？"
      }
    ],
    "max_tokens": 300
  }' | jq '.'

echo ""


# ============================================
# 示例7: 调整参数
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例7: 调整生成参数${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "调整 temperature 和 max_tokens 参数"
echo ""

echo -e "${YELLOW}响应 (temperature=0.9, max_tokens=100):${NC}"
curl -s -X POST "${BLUEEAGLE_BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "给我一个创意故事的开头"
      }
    ],
    "temperature": 0.9,
    "max_tokens": 100
  }' | jq '.'

echo ""


# ============================================
# 示例8: 获取可用模型列表
# ============================================

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  示例8: 获取可用模型列表${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}请求:${NC}"
echo "获取当前可用的模型列表"
echo ""

echo -e "${YELLOW}响应:${NC}"
curl -s -X GET "${BLUEEAGLE_BASE_URL}/models" \
  -H "Authorization: Bearer ${BLUEEAGLE_API_KEY}" | jq '.'

echo ""


# ============================================
# 完成
# ============================================

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  所有示例执行完成！${NC}"
echo -e "${BLUE}  更多信息请访问: https://ahg.codes${NC}"
echo -e "${BLUE}================================================${NC}"
