extends Effect
class_name InherentEffect

func _init():
    id = "inherent"
    name = "固有"
    type = "keyword"
    max_stacks = 1
    desc = "开局必定在手牌"
    triggers = ["on_game_start"]
    logic = {"action": "add_to_hand"}
    tag = "2"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_game_start":
        if target.has_method("add_to_hand"):
            target.add_to_hand(self)
