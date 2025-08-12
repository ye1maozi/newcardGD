extends Effect
class_name HeavyWoundEffect

func _init():
    id = "heavy_wound"
    name = "重伤"
    type = "status"
    max_stacks = 99
    desc = "无法打出"
    triggers = ["on_draw"]
    logic = {"action": "unplayable"}
    tag = "21"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_draw":
        if hasattr(target, "set_unplayable"):
            target.set_unplayable()
