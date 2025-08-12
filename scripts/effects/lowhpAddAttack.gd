extends Effect
class_name LowhpAddAttackEffect

func _init():
    id = "lowhpAddAttack"
    name = "低血高攻"
    type = "buff"
    max_stacks = 1
    desc = "低于指定血量时攻击提升"
    triggers = ["on_hp_change"]
    logic = {"action": "modify_attack_when_lowhp", "hpper": "{hpper}", "attack": "{attack}"}
    tag = "4"

func on_trigger(trigger_type: String, target, context = {}):
    if trigger_type == "on_hp_change":
        if target.has_method("modify_attack_when_lowhp"):
            target.modify_attack_when_lowhp(logic.hpper, logic.attack)
