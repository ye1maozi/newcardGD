extends Effect
class_name BattleStanceEffect

func _init():
    id = "battle_stance"
    name = "战斗姿态"
    type = "buff"
    max_stacks = 1
    desc = "进入战斗姿态攻击+1"
    triggers = ["on_gain"]
    logic = {"action": "modify_attribute", "attribute": "attack", "value": 1}
    tag = "10"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain":
        if hasattr(target, "modify_attribute"):
            target.modify_attribute(logic.attribute, logic.value)
