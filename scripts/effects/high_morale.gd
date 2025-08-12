extends Effect
class_name HighMoraleEffect

func _init():
    id = "high_morale"
    name = "士气高昂"
    type = "buff"
    max_stacks = 99
    desc = "进入战斗姿态后下x张攻击牌+3攻击"
    triggers = ["on_enter_stance"]
    logic = {"action": "buff_next_attacks", "amount": 3, "count": "x"}
    tag = "12"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_enter_stance":
        if hasattr(target, "buff_next_attacks"):
            target.buff_next_attacks(logic.amount, logic.count)
