extends HandlerBase
class_name AddArmorEffectHandler

func apply(target, logic, context):
	var amount = 0
	if logic.has("amount"):
		amount = logic.amount
	if context.has("amount"):
		amount = context.amount
	if target.has_method("add_armor"):
		target.add_armor(amount)
