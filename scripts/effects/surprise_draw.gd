extends Effect
class_name SurpriseDrawEffect

func _init():
    id = "surprise_draw"
    name = "出其不意"
    type = "buff"
    max_stacks = 1
    desc = "每抽到状态牌再抽1张牌"
    triggers = ["on_draw_state"]
    logic = {"action": "draw_cards", "amount": 1}
    tag = "26"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_draw_state":
        if hasattr(target, "draw_cards"):
            target.draw_cards(logic.amount)
