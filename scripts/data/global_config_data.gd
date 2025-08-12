extends RefCounted
class_name GlobalConfigData

var default_hero: String
var default_archetype: String
var default_deck: String

static func from_csv(fields: Array) -> GlobalConfigData:
    var config = GlobalConfigData.new()
    config.default_hero = fields[0]
    config.default_archetype = fields[1]
    config.default_deck = fields[2] if fields.size() > 2 else ""
    return config
