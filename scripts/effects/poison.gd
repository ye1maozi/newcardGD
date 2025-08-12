extends Effect
class_name PoisonEffect

func _init():
    id = "poison"
    name = "中毒"
    type = "status"
    max_stacks = 99
    desc = "叠加层数伤害层数递减"
    triggers = ["on_card_use"]
    logic = {"action": "damage", "amount": "{damage} * stacks"}
    tag = "5"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_card_use":
        if target.has_method("apply_damage") and context.has("stacks"):
            var amount = int(context["damage"]) * int(context["stacks"])
            target.apply_damage(amount)
