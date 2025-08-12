extends RefCounted
class_name CharacterData

const CharacterFeatureData = preload("res://scripts/data/character_feature_data.gd")

var id: int
var name: String
var profession: String
var archetype: String
var desc: String
var hp: int
var energy: int
var max_energy: int
var attack: int
var defense: int
var armor: int
var energy_recover: int
var hp_recover: int
var init_hand: int
var hand_limit: int
var feature: CharacterFeatureData = null

static func from_csv(fields: Array) -> CharacterData:
    var char = CharacterData.new()
    char.id = int(fields[0])
    char.name = fields[1]
    char.profession = fields[2]
    char.archetype = fields[3]
    char.desc = fields[4]
    char.hp = int(fields[5])
    char.energy = int(fields[6])
    char.max_energy = int(fields[7])
    char.attack = int(fields[8])
    char.defense = int(fields[9])
    char.armor = int(fields[10])
    char.energy_recover = int(fields[11])
    char.hp_recover = int(fields[12])
    char.init_hand = int(fields[13])
    char.hand_limit = int(fields[14])
    # feature 字段如为 json 解析
    if fields[15].strip_edges().begins_with("{"):
        char.feature = CharacterFeatureData.from_json(fields[15])
    else:
        char.feature = null
    return char
