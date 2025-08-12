extends HandlerBase
class_name ExhaustEffectHandler

func apply(_target, logic, context):
	# target: EntityBase, context.card: 当前打出的卡牌
	if _target.handcard_system and context.has("card"):
		_target.handcard_system.move_to_exhaust(context.card)
		print("[Exhaust] 卡牌已移入消耗堆:", context.card)
