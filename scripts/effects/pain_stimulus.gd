extends Effect
class_name PainStimulusEffect

func _init():
    id = "pain_stimulus"
    name = "疼痛刺激"
    type = "buff"
    max_stacks = 1
    desc = "累计受4次伤害抽1牌"
    triggers = ["on_receive_damage"]
    logic = {"action": "draw_cards", "count": 4, "amount": 1}
    tag = "16"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_receive_damage":
        if hasattr(target, "draw_cards_on_damage"):
            target.draw_cards_on_damage(logic.count, logic.amount)
