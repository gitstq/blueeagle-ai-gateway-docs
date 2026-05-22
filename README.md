# 蓝鹰AI网关 | BlueEagle AI Gateway

<p align="center">
  <img src="https://img.shields.io/badge/消耗倍率-0.09x-36BC9B?style=for-the-badge" alt="消耗倍率">
  <img src="https://img.shields.io/badge/充值比例-1:1-5499C7?style=for-the-badge" alt="充值比例">
  <img src="https://img.shields.io/badge/号池-100%原生官方-E74C3C?style=for-the-badge" alt="原生号池">
  <img src="https://img.shields.io/badge/支持模型-OpenAI_Claude_Gemini-8E44AD?style=for-the-badge" alt="支持模型">
</p>

<p align="center">
  <a href="https://ahg.codes">🌐 官方网站</a> •
  <a href="#快速开始">🚀 快速开始</a> •
  <a href="#支持模型">📋 支持模型</a> •
  <a href="#充值与计费">💰 价格说明</a> •
  <a href="#竞品对比">⚔️ 竞品对比</a>
</p>

---

## 🎯 项目简介

**蓝鹰AI网关 (BlueEagle AI Gateway)** 是全球顶尖的大模型统一API网关，为开发者提供一站式接入所有主流AI模型的服务。

我们致力于让每个开发者都能以**极低成本**使用**最优质的AI能力**。

### ⭐ 核心数据

| 指标 | 数据 |
|------|------|
| **消耗倍率** | 仅 **0.09x**（官方定价的9%） |
| **充值比例** | **1:1**（1元人民币 = 1美元额度） |
| **账号类型** | 100% 原生官方号池 |
| **可用性** | 多账号智能负载均衡 |
| **故障切换** | 毫秒级自动切换 |

---

## ✨ 核心优势

### 💰 超低价格，极致性价比

- **消耗倍率 0.09x**：仅为官方定价的9%，同样的预算，多享10倍权益
- **充值比例 1:1**：1元人民币充值 = 1美元官方额度，零损耗
- **按量计费**：用多少付多少，绝不浪费
- **额度永不清零**：充值的额度永久有效

### 🛡️ 100% 原生官方号池

- ✅ 100% 官方渠道账号
- ✅ 无共享号、无二手转售
- ✅ 无二次中转，延迟更低
- ✅ 账号质量有保障

### ⚡ 高可用架构

- 🔄 多账号智能负载均衡
- 🔄 毫秒级自动故障切换
- 🔄 99.9% 服务可用性
- 🔄 7×24 小时技术支持

### 🔧 零门槛迁移

- ✅ 完全兼容 OpenAI 接口规范
- ✅ 只需修改 `base_url` 即可使用
- ✅ 支持所有主流 SDK
- ✅ 无需修改业务代码

---

## 📋 支持模型

| 厂商 | 模型 | 状态 | 说明 |
|------|------|------|------|
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> OpenAI | GPT-4o, GPT-4-turbo, GPT-4, GPT-3.5-turbo | ✅ 已支持 | 全系列支持 |
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> Anthropic | Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Sonnet | ✅ 已支持 | 全系列支持 |
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> Google | Gemini Pro, Gemini Ultra, Gemini Flash | ✅ 已支持 | 全系列支持 |
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> Antigravity | Antigravity 全系列 | ✅ 已支持 | 独家支持 |
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> DeepSeek | DeepSeek 系列 | 🔜 即将支持 | 开发中 |
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> 阿里云 | 通义千问 Qwen | 🔜 即将支持 | 开发中 |
| <img src="https://www.svgrepo.com/download/448954/ai.svg" width="20" height="20"/> Meta | Llama 3, Llama 2 | 🔜 即将支持 | 开发中 |

---

## 🚀 快速开始

### 1. 注册账号

访问 [https://ahg.codes](https://ahg.codes) 注册账号，注册即送测试额度！

### 2. 获取 API Key

登录后在控制台获取您的专属 API Key

### 3. 开始使用

#### curl 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "Hello, world!"
      }
    ]
  }'
```

#### Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"  # 只需修改这里
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "user", "content": "Hello, world!"}
    ]
)

print(response.choices[0].message.content)
```

#### Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY,
  baseURL: 'https://ahg.codes/v1'  // 只需修改这里
});

async function main() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'user', content: 'Hello, world!' }
    ]
  });
  
  console.log(response.choices[0].message.content);
}

main();
```

---

## 💰 充值与计费说明

### 价格计算示例

| 场景 | 官方价格 | 蓝鹰价格 | 节省 |
|------|---------|---------|------|
| GPT-4o 100万Token | $5 | ¥0.45 | **91%** |
| Claude 3.5 100万Token | $3 | ¥0.27 | **91%** |
| Gemini Pro 100万Token | $1.25 | ¥0.11 | **91%** |

### 计费特点

- 📊 **按量计费**：根据实际消耗计费，绝无隐形消费
- 💾 **额度永不过期**：充值后额度永久有效
- 💳 **自动扣费**：无需手动操作，余额不足时自动提示

---

## ⚔️ 竞品对比

| 功能/特性 | 蓝鹰AI网关 | 传统中转 | 官方直连 |
|-----------|:----------:|:--------:|:--------:|
| 价格倍率 | **0.09x** | 0.3x-0.8x | 1.0x |
| 充值比例 | **1:1** | 0.3:1-0.8:1 | 1:1 |
| 账号质量 | ✅ 原生官方 | ❌ 共享/二手 | ✅ 官方 |
| 稳定性 | ✅ 多账号均衡 | ⚠️ 单点故障 | ✅ 高 |
| 延迟 | ✅ 低延迟 | ⚠️ 中等延迟 | ✅ 最低 |
| 免费测试 | ✅ 支持 | ❌ 通常不支持 | ❌ 不支持 |
| 额度清零 | ✅ 永不清零 | ❌ 通常清零 | ✅ 永久 |

---

## 📞 联系与支持

- 🌐 **官方网站**: [https://ahg.codes](https://ahg.codes)
- 📧 **技术支持**: [support@ahg.codes](mailto:support@ahg.codes)
- 💬 **交流群**: 加入官网获取最新联系方式

---

## ❓ 常见问题

**Q: 支持哪些支付方式？**
A: 支持微信、支付宝、银行卡等多种支付方式。

**Q: 如何保证账号安全？**
A: 我们只使用官方渠道账号，全程加密传输，定期轮换。

**Q: 额度用不完会清零吗？**
A: 不会！充值后的额度永久有效，永不清零。

**Q: 如何获取更多额度？**
A: 在 [https://ahg.codes](https://ahg.codes) 控制台充值即可。

---

## ⚠️ 免责声明

1. 本项目仅提供 API 转发服务，所有 AI 模型版权归相应厂商所有
2. 请合理使用 AI 服务，遵守各平台使用条款
3. 我们不对用户的使用行为承担任何法律责任
4. 详细服务条款请参阅 [官网](https://ahg.codes)

---

<p align="center">
  <strong>🚀 让每个开发者都能用上最好的AI能力 🚀</strong>
  <br>
  <a href="https://ahg.codes">立即开始使用</a> • <a href="#快速开始">查看文档</a>
</p>

---

# English Version

# BlueEagle AI Gateway

<p align="center">
  <img src="https://img.shields.io/badge/Consumption_Rate-0.09x-36BC9B?style=for-the-badge" alt="Consumption Rate">
  <img src="https://img.shields.io/badge/Top_Up_Ratio-1:1-5499C7?style=for-the-badge" alt="Top-up Ratio">
  <img src="https://img.shields.io/badge/Account_Pool-100%_Official-E74C3C?style=for-the-badge" alt="Official Account Pool">
  <img src="https://img.shields.io/badge/Models-OpenAI_Claude_Gemini-8E44AD?style=for-the-badge" alt="Supported Models">
</p>

## 🎯 About

**BlueEagle AI Gateway** is the world's top unified AI API gateway, providing developers with one-stop access to all major AI models.

### ⭐ Key Metrics

| Metric | Value |
|--------|-------|
| **Consumption Rate** | Only **0.09x** (9% of official pricing) |
| **Top-up Ratio** | **1:1** (¥1 = $1 credit) |
| **Account Type** | 100% Official Account Pool |
| **Availability** | Multi-account Smart Load Balancing |
| **Failover** | Millisecond-level Auto-switching |

## ✨ Key Features

- 💰 **Ultra-low Price**: Only 0.09x of official pricing
- 🛡️ **100% Official Accounts**: No shared accounts, no reselling
- ⚡ **High Availability**: 99.9% uptime with automatic failover
- 🔧 **Zero Migration**: OpenAI-compatible API, just change base_url

## 📋 Supported Models

| Provider | Models | Status |
|----------|--------|--------|
| OpenAI | GPT-4o, GPT-4-turbo, GPT-4, GPT-3.5-turbo | ✅ Supported |
| Anthropic | Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Sonnet | ✅ Supported |
| Google | Gemini Pro, Gemini Ultra, Gemini Flash | ✅ Supported |
| Antigravity | Antigravity Series | ✅ Supported |
| DeepSeek | DeepSeek Series | 🔜 Coming Soon |
| Alibaba | Qwen | 🔜 Coming Soon |
| Meta | Llama 3, Llama 2 | 🔜 Coming Soon |

## 🚀 Quick Start

### 1. Register

Visit [https://ahg.codes](https://ahg.codes) to register and get free test credits!

### 2. Get API Key

Get your API key from the dashboard after login.

### 3. Start Using

#### Python

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[{"role": "user", "content": "Hello!"}]
)
```

#### Node.js

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY,
  baseURL: 'https://ahg.codes/v1'
});
```

#### curl

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{"model": "gpt-4o", "messages": [{"role": "user", "content": "Hello!"}]}'
```

## 📞 Contact

- 🌐 **Website**: [https://ahg.codes](https://ahg.codes)
- 📧 **Support**: support@ahg.codes

---

<p align="center">
  <strong>🚀 Making the best AI accessible to every developer 🚀</strong>
</p>

**Star us on GitHub if this project helps you! ⭐**
