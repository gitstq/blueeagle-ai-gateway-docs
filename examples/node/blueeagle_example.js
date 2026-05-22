/**
 * 蓝鹰AI网关 Node.js SDK 示例
 * BlueEagle AI Gateway Node.js SDK Examples
 * 
 * 使用前请先安装: npm install openai
 */

import OpenAI from 'openai';

// ============================================
// 配置 - Configuration
// ============================================

// 方式1: 环境变量 (推荐 / Recommended)
// export BLUEEAGLE_API_KEY="your-api-key"

const blueEagle = new OpenAI({
  apiKey: process.env.BLUEEAGLE_API_KEY || 'YOUR_API_KEY_HERE',
  baseURL: 'https://ahg.codes/v1',
  timeout: 60000,
  maxRetries: 3,
});


// ============================================
// 示例1: 基础对话 - Basic Chat
// ============================================

async function basicChat() {
  console.log('\n' + '='.repeat(50));
  console.log('基础对话示例:');
  console.log('='.repeat(50));

  const response = await blueEagle.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: '你是一个有用的AI助手。' },
      { role: 'user', content: '请用Python写一个快速排序算法。' }
    ],
    temperature: 0.7,
    max_tokens: 1000,
  });

  console.log('用户: 请用Python写一个快速排序算法。');
  console.log('助手:', response.choices[0].message.content);
  
  return response;
}


// ============================================
// 示例2: 流式输出 - Streaming Response
// ============================================

async function streamingChat() {
  console.log('\n' + '='.repeat(50));
  console.log('流式输出示例:');
  console.log('='.repeat(50));

  const stream = await blueEagle.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'user', content: '用三句话解释什么是人工智能。' }
    ],
    stream: true,
  });

  process.stdout.write('助手: ');
  
  for await (const chunk of stream) {
    if (chunk.choices[0].delta.content) {
      process.stdout.write(chunk.choices[0].delta.content);
    }
  }
  
  console.log('\n');
}


// ============================================
// 示例3: 使用 Claude 模型
// ============================================

async function claudeChat() {
  console.log('\n' + '='.repeat(50));
  console.log('Claude 模型示例:');
  console.log('='.repeat(50));

  const response = await blueEagle.chat.completions.create({
    model: 'claude-3-5-sonnet-20240620',
    messages: [
      { role: 'user', content: '你好，请介绍一下你自己。' }
    ],
    max_tokens: 500,
  });

  console.log('用户: 你好，请介绍一下你自己。');
  console.log('助手:', response.choices[0].message.content);
  
  return response;
}


// ============================================
// 示例4: 使用 Gemini 模型
// ============================================

async function geminiChat() {
  console.log('\n' + '='.repeat(50));
  console.log('Gemini 模型示例:');
  console.log('='.repeat(50));

  const response = await blueEagle.chat.completions.create({
    model: 'gemini-pro',
    messages: [
      { role: 'user', content: '你好，请介绍一下你自己。' }
    ],
    max_tokens: 500,
  });

  console.log('用户: 你好，请介绍一下你自己。');
  console.log('助手:', response.choices[0].message.content);
  
  return response;
}


// ============================================
// 示例5: 多轮对话 - Multi-turn Conversation
// ============================================

async function multiTurnChat() {
  console.log('\n' + '='.repeat(50));
  console.log('多轮对话示例:');
  console.log('='.repeat(50));

  const messages = [
    { role: 'system', content: '你是一个专业的Python编程导师。' },
    { role: 'user', content: '什么是装饰器？' }
  ];

  // 第一轮对话
  let response = await blueEagle.chat.completions.create({
    model: 'gpt-4o',
    messages: messages,
  });

  const assistantMessage = response.choices[0].message.content;
  console.log('第一轮:');
  console.log('用户:', messages[1].content);
  console.log('助手:', assistantMessage);

  // 添加助手回复到对话历史
  messages.push({ role: 'assistant', content: assistantMessage });

  // 第二轮对话
  messages.push({ role: 'user', content: '能给个实际的例子吗？' });

  response = await blueEagle.chat.completions.create({
    model: 'gpt-4o',
    messages: messages,
  });

  console.log('\n第二轮:');
  console.log('用户:', messages[messages.length - 1].content);
  console.log('助手:', response.choices[0].message.content);
  
  return response;
}


// ============================================
// 示例6: Function Calling
// ============================================

async function functionCalling() {
  console.log('\n' + '='.repeat(50));
  console.log('函数调用示例:');
  console.log('='.repeat(50));

  const tools = [
    {
      type: 'function',
      function: {
        name: 'get_weather',
        description: '获取指定城市的天气',
        parameters: {
          type: 'object',
          properties: {
            city: {
              type: 'string',
              description: '城市名称',
            }
          },
          required: ['city'],
        },
      }
    }
  ];

  const messages = [
    { role: 'user', content: '北京今天天气怎么样？' }
  ];

  const response = await blueEagle.chat.completions.create({
    model: 'gpt-4o',
    messages: messages,
    tools: tools,
  });

  console.log('用户:', messages[0].content);
  console.log('助手:', JSON.stringify(response.choices[0].message, null, 2));
  
  return response;
}


// ============================================
// 示例7: Token 使用统计
// ============================================

async function usageStats() {
  console.log('\n' + '='.repeat(50));
  console.log('Token 使用统计:');
  console.log('='.repeat(50));

  const response = await blueEagle.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'user', content: 'Hello!' }
    ],
    max_tokens: 10,
  });

  console.log('模型:', response.model);
  console.log('Prompt Tokens:', response.usage.prompt_tokens);
  console.log('Completion Tokens:', response.usage.completion_tokens);
  console.log('总 Tokens:', response.usage.total_tokens);
  
  return response;
}


// ============================================
// 主函数 - Main
// ============================================

async function main() {
  console.log('🚀 蓝鹰AI网关 Node.js SDK 示例');
  console.log('='.repeat(50));

  try {
    await basicChat();
    await streamingChat();
    await usageStats();
    // await claudeChat();  // 取消注释以测试 Claude
    // await geminiChat();  // 取消注释以测试 Gemini
    // await multiTurnChat();  // 取消注释以测试多轮对话
    // await functionCalling();  // 取消注释以测试函数调用
    
  } catch (error) {
    console.error('\n❌ 错误:', error.message);
    console.log('\n请确保已经:');
    console.log('1. 设置了 BLUEEAGLE_API_KEY 环境变量');
    console.log('2. 安装了依赖: npm install openai');
    console.log('3. 网络连接正常');
  }
}

main();
