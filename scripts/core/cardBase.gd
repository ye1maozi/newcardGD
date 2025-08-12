extends RefCounted
class_name CardBase

var uid: int
var id: int
var cost: int
var name: String
var desc: String
var type: String
var quality: String
var useeffect: String
var tags: String
var owner: EntityBase

func play(target: EntityBase, effect_system: EffectSystem):
    # 结算卡牌效果
    if useeffect != "":
        effect_system.trigger_effects(owner, "on_card_use", {"target": target, "card": self})
    # 其它结算逻辑
    pass