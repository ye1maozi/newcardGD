extends RefCounted
class_name EntityBase

var uid: int
var id: int
var name: String
var hp: int
var max_hp: int
var energy: int
var max_energy: int
var attack: int
var defense: int
var armor: int
var effects = {} # id: {effect, stacks, turns}
var handcard_system = null

func set_handcard_system(system):
	handcard_system = system

# 示例：通过 handcard_system 操作手牌
func add_card_to_hand(card):
	if handcard_system:
		handcard_system.add_card(card)

func remove_card_from_hand(card):
	if handcard_system:
		handcard_system.remove_card(card)

func move_card_to_exhaust(card):
	if handcard_system:
		handcard_system.move_to_exhaust(card)

func copy_card_to(dest, card):
	if handcard_system:
		handcard_system.copy_card(card, dest)

func add_effect(effect: Effect, stacks: int = 1, turns: int = 0):
	if not effects.has(effect.id):
		effects[effect.id] = {"effect": effect, "stacks": stacks, "turns": turns}
	else:
		effects[effect.id]["stacks"] += stacks
		if effect.max_stacks > 0:
			effects[effect.id]["stacks"] = min(effects[effect.id]["stacks"], effect.max_stacks)
		# 若传入更长持续回合则刷新
		if turns > 0:
			effects[effect.id]["turns"] = max(effects[effect.id]["turns"], turns)

func remove_effect(effect_id: String):
	if effects.has(effect_id):
		effects.erase(effect_id)

func get_effects_by_trigger(trigger_type: String) -> Array:
	var result = []
	for e in effects.values():
		if trigger_type in e["effect"].triggers:
			result.append(e["effect"])
	return result

func process_turn_start(effect_system):
	var to_remove = []
	for eid in effects:
		var e = effects[eid]
		if effect_system.has_handler(e["effect"].logic):
			effect_system.call_handler_on_turn_start(e["effect"], self, e)
		# 回合数减少
		if e["turns"] > 0:
			e["turns"] -= 1
			if e["turns"] <= 0:
				to_remove.append(eid)
	for eid in to_remove:
		remove_effect(eid)

func process_turn_end(effect_system):
	for eid in effects:
		var e = effects[eid]
		if effect_system.has_handler(e["effect"].logic):
			effect_system.call_handler_on_turn_end(e["effect"], self, e)

func apply_damage(amount: int):
	var dmg = max(amount - armor, 0)
	hp -= dmg
	if hp < 0:
		hp = 0

func add_buff(buff_id: String, duration: int = 1):
	# 可扩展 buff 机制
	pass

func modify_attribute(attr: String, value: int):
	if attr in self:
		self.set(attr, self.get(attr) + value)

func add_armor(amount: int):
	armor += amount
	# 可扩展护甲上限、触发事件等

func draw_cards(amount: int):
	# 这里仅做接口定义，具体实现由战斗管理或手牌系统负责
	print("[EntityBase] draw_cards called, amount:", amount)

func discard_cards(amount: int):
	# 这里仅做接口定义，具体实现由手牌系统负责
	print("[EntityBase] discard_cards called, amount:", amount)

func heal(amount: int):
	hp += amount
	if hp > max_hp:
		hp = max_hp
	print("[EntityBase] heal called, amount:", amount, "当前hp:", hp)

func restore_energy(amount: int):
	energy += amount
	if energy > max_energy:
		energy = max_energy
	print("[EntityBase] restore_energy called, amount:", amount, "当前energy:", energy)

func remove_armor(amount: int):
	armor -= amount
	if armor < 0:
		armor = 0
	print("[EntityBase] remove_armor called, amount:", amount, "当前armor:", armor)
