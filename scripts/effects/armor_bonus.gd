extends Effect
class_name ArmorBonusEffect

func _init():
    id = "armor_bonus"
    name = "护甲加成"
    type = "buff"
    max_stacks = 1
    desc = "每次获得护甲时额外获得1点"
    triggers = ["on_gain_armor"]
    logic = {"action": "add_armor", "amount": 1}
    tag = "23"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_gain_armor":
        if hasattr(target, "add_armor"):
            target.add_armor(logic.amount)
