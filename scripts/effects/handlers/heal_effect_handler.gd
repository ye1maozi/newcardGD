extends HandlerBase
class_name HealEffectHandler

func apply(_target, logic, context):
	var amount = 1
	if logic.has("amount"):
		amount = logic.amount
	if context.has("amount"):
		amount = context.amount
	if _target.has_method("heal"):
		_target.heal(amount)
