extends Effect
class_name BleedEffect

func _init():
    id = "bleed"
    name = "流血"
    type = "keyword"
    max_stacks = 10
    desc = "每次行动造成伤害"
    triggers = ["on_card_use"]
    logic = {"action": "damage", "amount": 5}
    tag = "1"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_card_use":
        if target.has_method("apply_damage"):
            target.apply_damage(logic.amount)
