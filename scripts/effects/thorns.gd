extends Effect
class_name ThornsEffect

func _init():
    id = "thorns"
    name = "荆棘"
    type = "buff"
    max_stacks = 99
    desc = "受到攻击时反弹伤害"
    triggers = ["on_be_attacked"]
    logic = {"action": "reflect_damage", "amount": 1}
    tag = "19"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_be_attacked":
        if hasattr(target, "reflect_damage"):
            target.reflect_damage(logic.amount)
