extends RefCounted
class_name EffectSystem

var effect_defs = {}

func _init():
	_register_default_handlers()
	load_effects()

func _register_default_handlers():
	action_handlers["damage"] = DamageEffectHandler.new()
	action_handlers["add_armor"] = AddArmorEffectHandler.new()
	action_handlers["draw_cards"] = DrawCardsEffectHandler.new()
	action_handlers["discard_cards"] = DiscardCardsEffectHandler.new()
	action_handlers["heal"] = HealEffectHandler.new()
	action_handlers["restore_energy"] = RestoreEnergyEffectHandler.new()
	action_handlers["remove_armor"] = RemoveArmorEffectHandler.new()
	action_handlers["bleed"] = BleedEffectHandler.new()
	action_handlers["exhaust"] = ExhaustEffectHandler.new()
	action_handlers["copy"] = CopyEffectHandler.new()
	# ... 可继续注册其它 handler ...

func register_handler(action: String, handler):
	action_handlers[action] = handler

func load_effects():
	var config_manager = ConfigManager.new()
	config_manager.load_all()
	for effect in config_manager.effects:
		effect_defs[effect.id] = effect

func apply_effect(target, effect_id: String, stacks: int = 1):
	if not effect_defs.has(effect_id):
		push_error("Effect id %s not found!" % effect_id)
		return
	var effect = effect_defs[effect_id]
	if target.has_method("add_effect"):
		target.add_effect(effect, stacks)

func remove_effect(target, effect_id: String):
	if target.has_method("remove_effect"):
		target.remove_effect(effect_id)

func trigger_effects(target, trigger_type: String, context = {}):
	if target.has_method("get_effects_by_trigger"):
		var effects = target.get_effects_by_trigger(trigger_type)
		for effect in effects:
			_execute_effect_logic(effect, target, context)

var action_handlers = {}

func _execute_effect_logic(effect, target, context):
	var logic = effect.logic # 现在已是 EffectLogicData 类型
	if logic and logic.action != "":
		var action = logic.action
		if action_handlers.has(action):
			action_handlers[action].apply(target, logic, context)
		else:
			push_error("Unknown effect action: %s" % action)

func has_handler(logic):
	if typeof(logic) == TYPE_STRING:
		logic = JSON.parse_string(logic)
	if typeof(logic) == TYPE_DICTIONARY and logic.has("action"):
		return action_handlers.has(logic.action)
	return false

func call_handler_on_turn_start(effect, target, effect_data):
	var logic = effect.logic
	if typeof(logic) == TYPE_STRING:
		logic = JSON.parse_string(logic)
	if typeof(logic) == TYPE_DICTIONARY and logic.has("action"):
		var action = logic.action
		if action_handlers.has(action):
			var handler = action_handlers[action]
			if handler.has_method("on_turn_start"):
				handler.on_turn_start(target, effect_data)

func call_handler_on_turn_end(effect, target, effect_data):
	var logic = effect.logic
	if typeof(logic) == TYPE_STRING:
		logic = JSON.parse_string(logic)
	if typeof(logic) == TYPE_DICTIONARY and logic.has("action"):
		var action = logic.action
		if action_handlers.has(action):
			var handler = action_handlers[action]
			if handler.has_method("on_turn_end"):
				handler.on_turn_end(target, effect_data)

# 引入 handler 策略类
const DamageEffectHandler = preload("res://scripts/effects/handlers/damage_effect_handler.gd")
const AddArmorEffectHandler = preload("res://scripts/effects/handlers/add_armor_effect_handler.gd")
const DrawCardsEffectHandler = preload("res://scripts/effects/handlers/draw_cards_effect_handler.gd")
const DiscardCardsEffectHandler = preload("res://scripts/effects/handlers/discard_cards_effect_handler.gd")
const HealEffectHandler = preload("res://scripts/effects/handlers/heal_effect_handler.gd")
const RestoreEnergyEffectHandler = preload("res://scripts/effects/handlers/restore_energy_effect_handler.gd")
const RemoveArmorEffectHandler = preload("res://scripts/effects/handlers/remove_armor_effect_handler.gd")
const BleedEffectHandler = preload("res://scripts/effects/handlers/bleed_effect_handler.gd")
const ExhaustEffectHandler = preload("res://scripts/effects/handlers/exhaust_effect_handler.gd")
const CopyEffectHandler = preload("res://scripts/effects/handlers/copy_effect_handler.gd")
const EffectLogicData = preload("res://scripts/data/effect_logic_data.gd")
