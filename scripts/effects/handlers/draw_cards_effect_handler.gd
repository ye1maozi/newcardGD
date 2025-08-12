extends HandlerBase
class_name DrawCardsEffectHandler

func apply(_target, logic, context):
	var amount = 1
	if logic.has("amount"):
		amount = logic.amount
	if context.has("amount"):
		amount = context.amount
	if _target.has_method("draw_cards"):
		_target.draw_cards(amount)
