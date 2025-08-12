extends HandlerBase
class_name DamageEffectHandler

func apply(_target, logic, context):
	var amount = 0
	if logic.has("amount"):
		amount = logic.amount
	if context.has("amount"):
		amount = context.amount
	if _target.has_method("apply_damage"):
		_target.apply_damage(amount)
