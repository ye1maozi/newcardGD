extends Effect
class_name OverdraftLifeEffect

func _init():
    id = "overdraft_life"
    name = "透支生命"
    type = "buff"
    max_stacks = 1
    desc = "受伤时优先扣生命上限"
    triggers = ["on_receive_damage"]
    logic = {"action": "damage_to_max_hp_if_lost_hp_gt_damage"}
    tag = "18"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_receive_damage":
        if hasattr(target, "damage_to_max_hp_if_lost_hp_gt_damage"):
            target.damage_to_max_hp_if_lost_hp_gt_damage()
