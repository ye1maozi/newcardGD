extends RefCounted
class_name CharacterFeatureData

var type: String = ""
var target: String = ""
var buff_id: String = ""
var params: Array = []

static func from_json(json_str: String) -> CharacterFeatureData:
	var data = CharacterFeatureData.new()
	var dict = JSON.parse_string(json_str)
	if typeof(dict) == TYPE_DICTIONARY:
		data.type = dict.get("type", "")
		data.target = dict.get("target", "")
		data.buff_id = dict.get("buff_id", "")
		data.params = dict.get("params", [])
	return data
