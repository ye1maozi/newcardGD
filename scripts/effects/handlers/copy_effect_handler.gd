extends HandlerBase
class_name CopyEffectHandler

func apply(_target, logic, context):
	var dest = "hand"
	if logic.has("dest"):
		dest = logic.dest
	if _target.handcard_system and context.has("card"):
		_target.handcard_system.copy_card(context.card, dest)
		print("[Copy] 复制卡牌到:", dest)
