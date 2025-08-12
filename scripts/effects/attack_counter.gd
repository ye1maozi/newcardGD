extends Effect
class_name AttackCounterEffect

func _init():
    id = "attack_counter"
    name = "攻击计数"
    type = "buff"
    max_stacks = 1
    desc = "每3张攻击牌+1攻击"
    triggers = ["on_card_use"]
    logic = {"action": "counter_attack_buff", "count": 3, "value": 1}
    tag = "14"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_card_use":
        if hasattr(target, "counter_attack_buff"):
            target.counter_attack_buff(logic.count, logic.value)
