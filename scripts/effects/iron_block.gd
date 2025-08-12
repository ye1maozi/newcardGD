extends Effect
class_name IronBlockEffect

func _init():
    id = "iron_block"
    name = "铁块"
    type = "keyword"
    max_stacks = 5
    desc = "抵挡指定次数伤害"
    triggers = ["on_damage"]
    logic = {"action": "block_damage", "blocks": "{blocks}"}
    tag = "7"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_damage":
        if hasattr(target, "block_damage"):
            target.block_damage(logic.blocks)
