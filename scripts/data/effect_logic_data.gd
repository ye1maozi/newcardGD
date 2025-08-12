extends RefCounted
class_name EffectLogicData

var action: String = ""
var amount: int = 0
var dest: String = "hand"

static func from_json(json_str: String) -> EffectLogicData:
	var data = EffectLogicData.new()
	var dict = JSON.parse_string(json_str)
	if typeof(dict) == TYPE_DICTIONARY:
		data.action = dict.get("action", "")
		data.amount = int(dict.get("amount", 0))
		data.dest = dict.get("dest", "hand")
	return data
