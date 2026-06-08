# 微信开发者工具第一次打开指南

## 1. 打开项目

打开微信开发者工具后，选择：

```text
小程序 -> 导入项目
```

项目目录选择：

```text
D:\Workspace\Agent\tree-identification-miniapp\miniprogram
```

AppID 可以先选择：

```text
使用测试号
```

如果工具提示 `touristappid` 不可用，也选择测试号即可。

## 2. 本地设置

进入项目后，点击右上角：

```text
详情 -> 本地设置
```

勾选：

```text
不校验合法域名、web-view、TLS 版本以及 HTTPS 证书
```

这个设置是为了让小程序开发阶段可以请求本地接口。

## 3. 先看页面

导入后应该能看到底部三个 tab：

```text
识别
历史
百科
```

第一步先测试：

1. 点击 `选择图片`
2. 从相册选择一张图片
3. 点击 `开始识别`
4. 查看识别结果
5. 切到 `历史` 页面，检查是否保存了记录

当前版本即使没有启动 Python 服务，也会展示一条演示结果。

## 4. 后续启动真实接口

如果要启动本地 Python 识别服务，再打开终端：

```bash
cd D:\Workspace\Agent\tree-identification-miniapp\ai-service
pip install -r requirements.txt
uvicorn app:app --reload --host 0.0.0.0 --port 8000
```

浏览器访问：

```text
http://127.0.0.1:8000/health
```

看到 `status: ok` 就说明接口启动成功。

## 5. 常见问题

### 页面空白

先点微信开发者工具上方的 `编译`。

### 请求失败

检查是否勾选了“不校验合法域名”。如果还没有启动 Python 服务，也没关系，当前小程序会自动展示演示结果。

### AppID 报错

第一次学习阶段可以使用测试号，不需要正式注册微信小程序。

