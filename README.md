# 基于深度学习的树木识别微信小程序

这是课程项目的初步开发骨架，目标是先跑通最小闭环：

图片上传/选择 -> 调用识别接口 -> 展示树种、置信度、Top-3 候选 -> 保存/展示历史记录。

## 项目结构

```text
tree-identification-miniapp
├── miniprogram          微信小程序前端
├── ai-service           Python FastAPI 识别服务
├── sql                  数据库建表脚本
└── docs                 项目说明、接口说明、任务分工
```

## 推荐技术栈

- 微信小程序：WXML + WXSS + JavaScript
- AI 服务：Python + FastAPI + PyTorch
- 后端管理系统：Spring Boot + MySQL，可参考老师给的 MES 项目
- 数据库：MySQL

## 第一阶段目标

先不要急着训练模型，第一阶段只需要跑通系统流程：

1. 小程序可以选择图片。
2. 小程序可以调用识别接口。
3. 接口返回模拟识别结果。
4. 小程序显示识别结果和 Top-3 候选。
5. 识别历史可以在本地展示。

第二阶段再把模拟识别接口替换成真实 PyTorch 模型。

## 本地运行方式

### 1. 启动 AI 服务

```bash
cd ai-service
pip install -r requirements.txt
uvicorn app:app --reload --host 0.0.0.0 --port 8000
```

访问：

```text
http://127.0.0.1:8000/health
```

### 2. 打开微信小程序

用微信开发者工具打开 `miniprogram` 目录。

开发阶段需要在微信开发者工具中勾选：

```text
详情 -> 本地设置 -> 不校验合法域名、web-view、TLS 版本以及 HTTPS 证书
```

否则小程序本地请求 `http://127.0.0.1:8000` 可能会被拦截。

## 后续接入 Spring Boot 的方式

当前小程序为了简单，直接请求 Python AI 服务。正式项目建议改成：

```text
微信小程序 -> Spring Boot 后端 -> Python AI 服务 -> 返回识别结果
```

Spring Boot 负责：

- 用户登录
- 图片上传
- 树种信息管理
- 识别记录保存
- 调用 Python 识别接口

Python 只负责：

- 加载模型
- 图片预处理
- 返回识别结果

