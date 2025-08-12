extends Effect
class_name StealthEffect

func _init():
    id = "stealth"
    name = "潜行"
    type = "status"
    max_stacks = 1
    desc = "隐身状态无法被指定为目标"
    triggers = ["on_gain"]
    logic = {"action": "add_keyword", "keyword": "untargetable"}
    tag = "6"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain":
        if hasattr(target, "add_keyword"):
            target.add_keyword(logic.keyword)
