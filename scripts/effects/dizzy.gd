extends Effect
class_name DizzyEffect

func _init():
    id = "dizzy"
    name = "眩晕"
    type = "status"
    max_stacks = 99
    desc = "可打出无效果"
    triggers = ["on_play"]
    logic = {"action": "none"}
    tag = "22"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_play":
        if hasattr(target, "play_no_effect"):
            target.play_no_effect()
