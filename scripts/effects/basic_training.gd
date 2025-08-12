extends Effect
class_name BasicTrainingEffect

func _init():
    id = "basic_training"
    name = "基础训练"
    type = "buff"
    max_stacks = 1
    desc = "所有打击牌伤害+1"
    triggers = ["on_gain"]
    logic = {"action": "modify_card_attr", "target": "strike", "value": 1}
    tag = "9"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain":
        if hasattr(target, "modify_card_attr"):
            target.modify_card_attr(logic.target, logic.value)
