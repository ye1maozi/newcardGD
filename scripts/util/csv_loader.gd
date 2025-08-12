extends Node
class_name CsvLoader

static func load_cards(path: String) -> Array:
	var result = []
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		file.get_line() # skip header
		while not file.eof_reached():
			var line = file.get_line()
			if line.strip_edges() == "":
				continue
			var fields = line.split(",") 
			var card = CardData.from_csv(fields)
			result.append(card)
		file.close()
	return result

static func load_characters(path: String) -> Array:
	var result = []
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		file.get_line() # skip header
		while not file.eof_reached():
			var line = file.get_line()
			if line.strip_edges() == "" or line.begins_with("#"):
				continue
			var fields = line.split(",")
			var character = CharacterData.from_csv(fields)
			result.append(character)
		file.close()
	return result

static func load_effects(path: String) -> Array:
	var result = []
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		file.get_line() # skip header
		while not file.eof_reached():
			var line = file.get_line()
			if line.strip_edges() == "":
				continue
			var fields = line.split(",")
			var effect = EffectData.from_csv(fields)
			result.append(effect)
		file.close()
	return result

static func load_global_config(path: String) -> GlobalConfigData:
	var file = FileAccess.open(path, FileAccess.READ)
	var config = GlobalConfigData.new()
	if file:
		file.get_line() # skip header
		var line = file.get_line()
		var fields = line.split(",")
		config = GlobalConfigData.from_csv(fields)
		file.close()
	return config
