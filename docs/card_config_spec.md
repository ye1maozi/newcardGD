# 卡牌对战项目配置字段说明（精简对照版）

本说明文档严格对照《@card》《核心规则.txt》策划内容，仅保留文档中明确出现和实际需要的配置字段，避免过度设计。

---
---

## 2. 职业、流派与基础属性
chatacter.csv

| 字段名           | 类型   | 说明           | 示例         |
|:----------------|:------|:--------------|:-------------|
| profession      | str   | 职业           | 战士         |
| archetype       | str   | 流派           | 武器         |
| hp         | int   | 基础生命值       | 180          |
| energy     | int   | 基础能量值       | 6            |
｜ max_energy | int | 最大能量 ｜ 20 ｜
| attack     | int   | 基础攻击         | 0            |
| defense    | int   | 基础防御         | 0            |
| armor | int| 护甲 |0 |
| energy_recover  | int   | 能量恢复速度（秒/点）| 5        |
| hp_recover  | int   | 生命恢复速度（秒/点）| 5        |
| init_hand       | int   | 初始手牌数       | 2            |
| hand_limit      | int   | 手牌上限         | 10           |
| feature| str   | 职业特性 json        | "{\"type\":\"add_buff\",\"target\":\"self\",\"buff_id\":\"addCardAttrs\",\"params\":[{\"target\":\"strike\",\"value\":2}]}" |

---

## 3. 能量与品质解锁
level.csv
| 字段名       | 类型   | 说明           | 示例         |
|:------------|:------|:--------------|:-------------|
| unlock_level| int   | 解锁等级       | 2            |
| cost        | int   | 能量消耗       | 2            |
| quality_unlock| str | 解锁品质       | blue         |

---

---

## 5. 卡牌基础属性
card.csv
| 字段名         | 类型   | 说明           | 示例         |
|:--------------|:------|:--------------|:-------------|
| id            | int   | 卡牌唯一编号     | 101          |
| name          | str   | 卡牌名称         | 打击         |
| desc          | str   | 卡牌描述         | 对目标造成6点伤害 |
| profession    | str   | 所属职业         | 战士         |
| archetype     | str   | 流派             | 武器         |
| type          | str   | 卡牌类型         | attack       |
| quality       | str   | 品质             | white        |
| cost          | int   | 能量消耗         | 1            |
| hp_cost       | int   | 生命消耗         | 0            |
| useeffect        | str   | 效果标识/参数 json    | damage:6     |
| tags          | str   | 关键词/标签       | 伤害         |
| cast_time     | float | 释放时间(s)      | 0            |
| special       | str   | 特殊机制json         | 固有，抽卡获得效果         |
| iscost  |  int |  是否消耗| 0/1 |
| max_count     | int   | 卡组上限         | 2            |
| posteffect  | str | 使用后效果标识/参数json 配置通useeffect damage:6| 
| condition | str |使用限制json｜cannotuse :1 |

---

## 6. 机制/词缀/buff/debuff配置

effect.csv 单纯的行为效果，所有设置都需要传入
| 字段名        | 类型   | 说明           | 示例         |
|:-------------|:------|:--------------|:-------------|
| id  |    | 机制ID         | 1            |
| name         | str   | 机制/词缀名称   | 流血         |
| type         | str   | 类型           | debuff       |
|max_stacks | int | 可堆叠数 | 10|
|desc| str | 描述| 流血|
| triggers | str | 触发时机json| on_card_use ，on_trigger|
| logic| str |执行逻辑json| block_damage  |
|tag |str | 组别 | 1,2,3(用于驱散等) |



---

## 8. 玩法规则与全局参数
global_config
| 字段名         | 类型   | 说明           | 示例         |
|:--------------|:------|:--------------|:-------------|
| draw_interval  | int   | 抽卡间隔（秒）   | 10          |
| hand_limit     | int   | 默认手牌上限         | 10          |
