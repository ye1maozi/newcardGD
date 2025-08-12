extends HandlerBase
class_name DiscardCardsEffectHandler

func apply(_target, logic, context):
	var amount = 1
	if logic.has("amount"):
		amount = logic.amount
	if context.has("amount"):
		amount = context.amount
	if _target.has_method("discard_cards"):
		_target.discard_cards(amount)
