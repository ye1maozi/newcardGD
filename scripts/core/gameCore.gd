extends RefCounted
class_name GameCore

static var instance: GameCore = null

var config_manager: ConfigManager
var effect_system: EffectSystem
var battle_manager: BattleManager

func _init():
	GameCore.instance = self
	config_manager = ConfigManager.new()
	config_manager.load_all()
	effect_system = EffectSystem.new()
	battle_manager = BattleManager.new()
	battle_manager.set_effect_system(effect_system)
	print("GameCore 初始化完成，所有管理器已就绪。")
