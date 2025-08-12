extends Effect
class_name SlowEffect

func _init():
    id = "slow"
    name = "减速"
    type = "debuff"
    max_stacks = 1
    desc = "减速6秒"
    triggers = ["on_gain"]
    logic = {"action": "apply_slow", "duration": 6}
    tag = "20"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain":
        if hasattr(target, "apply_slow"):
            target.apply_slow(logic.duration)
