extends Effect
class_name DemonPowerEffect

func _init():
    id = "demon_power"
    name = "恶魔之力"
    type = "buff"
    max_stacks = 1
    desc = "攻击牌消耗生命上限"
    triggers = ["on_card_use"]
    logic = {"action": "replace_cost", "type": "attack", "from": "energy", "to": "max_hp"}
    tag = "17"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_card_use":
        if hasattr(target, "replace_cost"):
            target.replace_cost(logic.type, logic.from, logic.to)
