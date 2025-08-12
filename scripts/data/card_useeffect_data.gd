extends RefCounted
class_name CardUseeffectData

var type: String = ""
var target: String = ""
var amount: int = 0
var card_id: String = ""
var effect: Dictionary = {}
var buff_id: String = ""
var duration: int = 0
var stacks: int = 0
var hits: int = 1
var params: Array = []

static func from_json(json_str: String) -> CardUseeffectData:
	var data = CardUseeffectData.new()
	var dict = JSON.parse_string(json_str)
	if typeof(dict) == TYPE_DICTIONARY:
		data.type = dict.get("type", "")
		data.target = dict.get("target", "")
		data.amount = int(dict.get("amount", 0))
		data.card_id = dict.get("card_id", "")
		data.effect = dict.get("effect", {})
		data.buff_id = dict.get("buff_id", "")
		data.duration = int(dict.get("duration", 0))
		data.stacks = int(dict.get("stacks", 0))
		data.hits = int(dict.get("hits", 1))
		data.params = dict.get("params", [])
	return data
