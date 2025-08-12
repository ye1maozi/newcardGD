extends RefCounted
class_name ConfigManager

var cards = []
var characters = []
var effects = []
var global_config = null

# 假设有 CSV 解析工具 util/csv_loader.gd，后续可实现
func load_all():
    cards = CsvLoader.load_cards("res://data/cards.csv")
    characters = CsvLoader.load_characters("res://data/characters.csv")
    effects = CsvLoader.load_effects("res://data/effects.csv")
    global_config = CsvLoader.load_global_config("res://data/global_config.csv")

func get_card_by_id(card_id: int) -> CardData:
    for card in cards:
        if card.id == card_id:
            return card
    return null

func get_character_by_id(char_id: int) -> CharacterData:
    for character in characters:
        if character.id == char_id:
            return character
    return null

func get_effect_by_id(effect_id: String) -> EffectData:
    for effect in effects:
        if effect.id == effect_id:
            return effect
    return null

func get_global_config() -> GlobalConfigData:
    return global_config
