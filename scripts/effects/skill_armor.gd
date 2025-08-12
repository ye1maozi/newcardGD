extends Effect
class_name SkillArmorEffect

func _init():
    id = "skill_armor"
    name = "技能护甲"
    type = "buff"
    max_stacks = 1
    desc = "每打出1张技能牌获得2点护甲"
    triggers = ["on_card_use"]
    logic = {"action": "add_armor_on_skill", "amount": 2}
    tag = "24"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_card_use":
        if hasattr(target, "add_armor_on_skill"):
            target.add_armor_on_skill(logic.amount)
