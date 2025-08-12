extends Effect
class_name PermanentAttackEffect

func _init():
    id = "permanent_attack"
    name = "永久攻击"
    type = "buff"
    max_stacks = 1
    desc = "永久提升攻击"
    triggers = ["on_gain"]
    logic = {"action": "modify_attribute", "attribute": "attack", "value": 2}
    tag = "13"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain":
        if hasattr(target, "modify_attribute"):
            target.modify_attribute(logic.attribute, logic.value)
