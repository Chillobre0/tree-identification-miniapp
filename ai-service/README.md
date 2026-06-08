# AI 识别服务

当前版本是模拟识别服务，用于先跑通小程序调用流程。

## 启动

```bash
pip install -r requirements.txt
uvicorn app:app --reload --host 0.0.0.0 --port 8000
```

## 测试

浏览器访问：

```text
http://127.0.0.1:8000/health
```

如果返回 `status: ok`，说明服务启动成功。

## 后续替换为真实模型

后续可以在 `predict` 函数中加入：

1. 读取上传图片
2. PIL/OpenCV 预处理
3. PyTorch 模型推理
4. Softmax 得到置信度
5. 返回 Top-3 结果

