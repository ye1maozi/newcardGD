extends RefCounted
class_name CardData

const CardUseeffectData = preload("res://scripts/data/card_useeffect_data.gd")

var id: int
var name: String
var desc: String
var profession: String
var archetype: String
var type: String
var quality: String
var cost: int
var hp_cost: int
var useeffect: Array = [] # Array[CardUseeffectData]
var tags: String
var cast_time: float
var special: Variant = null # 可为 json 或字符串
var iscost: int
var max_count: int
var posteffect: String
var condition: String

static func from_csv(fields: Array) -> CardData:
	var card = CardData.new()
	card.id = int(fields[0])
	card.name = fields[1]
	card.desc = fields[2]
	card.profession = fields[3]
	card.archetype = fields[4]
	card.type = fields[5]
	card.quality = fields[6]
	card.cost = int(fields[7])
	card.hp_cost = int(fields[8])
	# useeffect 解析为数组
	card.useeffect = []
	if fields[9].strip_edges() != "":
		var arr = JSON.parse_string(fields[9])
		if typeof(arr) == TYPE_ARRAY:
			for item in arr:
				card.useeffect.append(CardUseeffectData.from_json(JSON.stringify(item)))
	card.tags = fields[10]
	card.cast_time = float(fields[11]) if fields[11] != "" else 0.0
	# special 字段如为 json 也解析
	if fields[12].strip_edges().begins_with("{") or fields[12].strip_edges().begins_with("["):
		card.special = JSON.parse_string(fields[12])
	else:
		card.special = fields[12]
	card.iscost = int(fields[13]) if fields[13] != "" else 0
	card.max_count = int(fields[14]) if fields[14] != "" else 0
	card.posteffect = fields[15]
	card.condition = fields[16] if fields.size() > 16 else ""
	return card
