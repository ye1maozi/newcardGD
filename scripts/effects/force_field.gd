extends Effect
class_name ForceFieldEffect

func _init():
    id = "force_field"
    name = "力场"
    type = "keyword"
    max_stacks = 10
    desc = "无视指定数值以下攻击"
    triggers = ["on_damage"]
    logic = {"action": "ignore_damage", "threshold": "{threshold}"}
    tag = "8"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_damage":
        if hasattr(target, "ignore_damage"):
            target.ignore_damage(logic.threshold)
