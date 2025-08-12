extends RefCounted
class_name EffectData

const EffectLogicData = preload("res://scripts/data/effect_logic_data.gd")

var id: String
var name: String
var type: String
var max_stacks: int
var desc: String
var triggers: String
var logic: EffectLogicData
var tag: String

static func from_csv(fields: Array) -> EffectData:
    var effect = EffectData.new()
    effect.id = fields[0]
    effect.name = fields[1]
    effect.type = fields[2]
    effect.max_stacks = int(fields[3])
    effect.desc = fields[4]
    effect.triggers = fields[5]
    # 解析 logic json
    effect.logic = EffectLogicData.from_json(fields[6])
    effect.tag = fields[7] if fields.size() > 7 else ""
    return effect
