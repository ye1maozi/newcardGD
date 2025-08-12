extends Effect
class_name WaitForWorkEffect

func _init():
    id = "wait_for_work"
    name = "以逸待劳"
    type = "buff"
    max_stacks = 1
    desc = "进入防御姿态抽1牌"
    triggers = ["on_enter_stance"]
    logic = {"action": "draw_cards", "amount": 1}
    tag = "15"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_enter_stance":
        if hasattr(target, "draw_cards"):
            target.draw_cards(logic.amount)
