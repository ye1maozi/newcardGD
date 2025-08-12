extends HandlerBase
class_name BleedEffectHandler

func apply(_target, _logic, _context):
	# 通常不直接用 apply 触发
	pass

func on_turn_start(_target, effect_data):
	var stacks = effect_data["stacks"] if effect_data.has("stacks") else 1
	var logic = effect_data["effect"].logic
	var amount = 1
	if typeof(logic) == TYPE_STRING:
		logic = JSON.parse_string(logic)
	if typeof(logic) == TYPE_DICTIONARY and logic.has("amount"):
		amount = int(logic.amount) * stacks
	if _target.has_method("apply_damage"):
		_target.apply_damage(amount)
		print("[Bleed] 造成流血伤害:", amount)
