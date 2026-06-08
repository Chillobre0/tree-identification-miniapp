CREATE DATABASE IF NOT EXISTS tree_identification
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE tree_identification;

CREATE TABLE IF NOT EXISTS tree_species (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
  name VARCHAR(64) NOT NULL COMMENT '树种中文名',
  latin_name VARCHAR(128) COMMENT '拉丁名',
  family_name VARCHAR(64) COMMENT '科名',
  genus_name VARCHAR(64) COMMENT '属名',
  description TEXT COMMENT '树种简介',
  feature_text TEXT COMMENT '识别特征',
  cover_image VARCHAR(255) COMMENT '封面图片路径',
  status TINYINT DEFAULT 1 COMMENT '状态：1启用，0禁用',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT='树种信息表';

CREATE TABLE IF NOT EXISTS tree_image (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
  species_id BIGINT NOT NULL COMMENT '树种ID',
  image_path VARCHAR(255) NOT NULL COMMENT '图片路径',
  image_type VARCHAR(32) DEFAULT 'leaf' COMMENT '图片类型：leaf/flower/fruit/bark/tree',
  dataset_split VARCHAR(16) DEFAULT 'train' COMMENT '数据集划分：train/val/test',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_species_id (species_id)
) COMMENT='树木训练图片表';

CREATE TABLE IF NOT EXISTS recognition_record (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
  user_id BIGINT COMMENT '用户ID',
  image_path VARCHAR(255) NOT NULL COMMENT '识别图片路径',
  predicted_species_id BIGINT COMMENT '预测树种ID',
  predicted_name VARCHAR(64) COMMENT '预测树种名称',
  confidence DECIMAL(6, 4) COMMENT '置信度',
  top_results JSON COMMENT 'Top候选结果',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_user_id (user_id),
  INDEX idx_species_id (predicted_species_id)
) COMMENT='识别记录表';

CREATE TABLE IF NOT EXISTS model_version (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
  model_name VARCHAR(128) NOT NULL COMMENT '模型名称',
  model_path VARCHAR(255) NOT NULL COMMENT '模型文件路径',
  class_count INT COMMENT '识别类别数量',
  accuracy DECIMAL(6, 4) COMMENT '测试准确率',
  is_active TINYINT DEFAULT 0 COMMENT '是否启用：1启用，0停用',
  remark VARCHAR(255) COMMENT '备注',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='模型版本表';

CREATE TABLE IF NOT EXISTS recognition_feedback (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
  record_id BIGINT NOT NULL COMMENT '识别记录ID',
  is_correct TINYINT COMMENT '是否正确：1正确，0错误',
  correct_species_id BIGINT COMMENT '用户反馈正确树种ID',
  remark VARCHAR(255) COMMENT '反馈备注',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_record_id (record_id)
) COMMENT='识别反馈表';

INSERT INTO tree_species (name, latin_name, family_name, genus_name, description, feature_text)
VALUES
('银杏', 'Ginkgo biloba', '银杏科', '银杏属', '银杏是常见落叶乔木，叶片呈扇形，秋季变为金黄色。', '叶片扇形，叶脉呈二叉状分叉。'),
('香樟', 'Cinnamomum camphora', '樟科', '樟属', '香樟为常绿乔木，叶片有樟脑香气，是城市绿化常见树种。', '叶片革质，有明显三出脉，揉搓有香气。'),
('枫树', 'Acer spp.', '无患子科', '槭属', '枫树叶片通常掌状分裂，秋季颜色鲜明，常用于园林景观。', '叶片多为掌状分裂，叶缘有锯齿。');

