extends Effect
class_name BurningExplodeEffect

func _init():
    id = "burning_explode"
    name = "爆燃"
    type = "buff"
    max_stacks = 1
    desc = "每抽到状态牌对所有敌方造成6点伤害"
    triggers = ["on_draw_state"]
    logic = {"action": "aoe_damage", "amount": 6}
    tag = "25"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_draw_state":
        if hasattr(target, "aoe_damage"):
            target.aoe_damage(logic.amount)
