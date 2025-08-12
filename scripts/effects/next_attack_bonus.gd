extends Effect
class_name NextAttackBonusEffect

func _init():
    id = "next_attack_bonus"
    name = "下次攻击加成"
    type = "buff"
    max_stacks = 1
    desc = "下次攻击牌+2攻击"
    triggers = ["on_card_use"]
    logic = {"action": "modify_next_card", "type": "attack", "value": 2}
    tag = "11"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_card_use":
        if hasattr(target, "modify_next_card"):
            target.modify_next_card(logic.type, logic.value)
