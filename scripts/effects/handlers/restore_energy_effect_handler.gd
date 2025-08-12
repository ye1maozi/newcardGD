extends HandlerBase
class_name RestoreEnergyEffectHandler

func apply(_target, logic, context):
	var amount = 1
	if logic.has("amount"):
		amount = logic.amount
	if context.has("amount"):
		amount = context.amount
	if _target.has_method("restore_energy"):
		_target.restore_energy(amount)
