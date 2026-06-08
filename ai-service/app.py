from hashlib import md5

from fastapi import FastAPI, File, UploadFile
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="Tree AI Service", version="0.2.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

SPECIES = [
    {
        "name": "银杏",
        "latinName": "Ginkgo biloba",
        "familyName": "银杏科",
        "description": "银杏是常见落叶乔木，叶片呈扇形，秋季变为金黄色，常用于城市绿化。",
        "featureText": "叶片扇形，叶脉呈二叉状分叉。"
    },
    {
        "name": "香樟",
        "latinName": "Cinnamomum camphora",
        "familyName": "樟科",
        "description": "香樟为常绿乔木，叶片有樟脑香气，在南方城市绿化中非常常见。",
        "featureText": "叶片革质，有明显三出脉，揉搓有香气。"
    },
    {
        "name": "枫树",
        "latinName": "Acer spp.",
        "familyName": "无患子科",
        "description": "枫树叶片通常掌状分裂，秋季色彩鲜明，具有较高观赏价值。",
        "featureText": "叶片多为掌状分裂，叶缘常有锯齿。"
    },
    {
        "name": "柳树",
        "latinName": "Salix spp.",
        "familyName": "杨柳科",
        "description": "柳树枝条柔软下垂，常生长于河岸、湖边等湿润环境。",
        "featureText": "叶片狭长，枝条细软下垂。"
    },
    {
        "name": "玉兰",
        "latinName": "Magnolia denudata",
        "familyName": "木兰科",
        "description": "玉兰春季先花后叶，花朵较大，是校园和公园中常见的观赏树种。",
        "featureText": "叶片宽大，春季常先开白色或淡色花。"
    },
    {
        "name": "桂花",
        "latinName": "Osmanthus fragrans",
        "familyName": "木犀科",
        "description": "桂花为常绿灌木或小乔木，秋季开花，有浓郁香气。",
        "featureText": "叶片革质，对生，叶缘常有细锯齿。"
    },
    {
        "name": "樱花",
        "latinName": "Prunus serrulata",
        "familyName": "蔷薇科",
        "description": "樱花春季开花，花色淡雅，常用于校园、公园和道路绿化。",
        "featureText": "叶片椭圆形，叶缘有锯齿，春季花朵成簇开放。"
    },
    {
        "name": "松树",
        "latinName": "Pinus spp.",
        "familyName": "松科",
        "description": "松树多为常绿针叶乔木，适应性强，是常见园林和山地树种。",
        "featureText": "叶片针状，常成束生长。"
    },
    {
        "name": "梧桐",
        "latinName": "Firmiana simplex",
        "familyName": "锦葵科",
        "description": "梧桐树干挺直，叶片较大，常见于校园和城市道路。",
        "featureText": "叶片宽大，常呈掌状浅裂。"
    },
    {
        "name": "榕树",
        "latinName": "Ficus microcarpa",
        "familyName": "桑科",
        "description": "榕树为常绿乔木，树冠宽大，在南方城市和公园中较常见。",
        "featureText": "叶片椭圆形，革质，常可见气生根。"
    },
]


@app.get("/health")
def health():
    return {
        "status": "ok",
        "service": "tree-ai-service",
        "speciesCount": len(SPECIES),
    }


@app.get("/species")
def list_species():
    return {
        "total": len(SPECIES),
        "list": SPECIES,
    }


@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    # 当前仍是模拟识别：根据图片内容生成稳定的伪预测结果。
    # 后续训练好 PyTorch 模型后，把这里替换成真实模型推理即可。
    content = await file.read()
    digest = md5(content or file.filename.encode("utf-8")).hexdigest()
    start = int(digest[:2], 16) % len(SPECIES)

    candidates = [SPECIES[(start + offset) % len(SPECIES)] for offset in range(3)]
    scores = [0.86, 0.09, 0.05]
    top3 = [
        {"name": item["name"], "confidence": score}
        for item, score in zip(candidates, scores)
    ]

    species = candidates[0]
    return {
        "species": species["name"],
        "latinName": species["latinName"],
        "confidence": scores[0],
        "description": species["description"],
        "top3": top3,
    }
