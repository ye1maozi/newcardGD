extends Effect
class_name AddCardAttrsEffect

func _init():
    id = "addCardAttrs"
    name = "加卡牌属性"
    type = "buff"
    max_stacks = 1
    desc = "指定类型卡牌属性提升"
    triggers = ["on_gain"]
    logic = {"action": "modify_card_attr", "target": "{target}", "value": "{value}"}
    tag = "3"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain":
        if target.has_method("modify_card_attr"):
            target.modify_card_attr(logic.target, logic.value)
