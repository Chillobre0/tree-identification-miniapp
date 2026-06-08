# 接口说明

## 识别接口

### POST `/predict`

用于上传图片并返回识别结果。

请求方式：`multipart/form-data`

字段：

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| file | File | 用户上传的树叶图片 |

返回示例：

```json
{
  "species": "银杏",
  "latinName": "Ginkgo biloba",
  "confidence": 0.92,
  "description": "银杏是常见落叶乔木，叶片呈扇形，秋季变为金黄色。",
  "top3": [
    { "name": "银杏", "confidence": 0.92 },
    { "name": "枫树", "confidence": 0.05 },
    { "name": "香樟", "confidence": 0.03 }
  ]
}
```

## 健康检查接口

### GET `/health`

返回示例：

```json
{
  "status": "ok",
  "service": "tree-ai-service"
}
```

