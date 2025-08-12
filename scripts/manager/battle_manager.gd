extends RefCounted
class_name BattleManager

var player: EntityBase
var enemy: EntityBase
var player_deck = []
var enemy_deck = []
var effect_system: EffectSystem = null
var turn: int = 1

func _init():
	# 初始化角色
	player = EntityBase.new()
	player.name = "玩家"
	player.hp = 30
	player.max_hp = 30
	player.energy = 3
	player.max_energy = 3
	enemy = EntityBase.new()
	enemy.name = "敌人"
	enemy.hp = 20
	enemy.max_hp = 20
	enemy.energy = 2
	enemy.max_energy = 2
	# 初始化卡组（可用 ConfigManager 加载）
	var card1 = CardBase.new()
	card1.id = 1
	card1.name = "打击"
	card1.cost = 1
	card1.owner = player
	player_deck.append(card1)
	var card2 = CardBase.new()
	card2.id = 2
	card2.name = "重击"
	card2.cost = 2
	card2.owner = player
	player_deck.append(card2)
	var card3 = CardBase.new()
	card3.id = 3
	card3.name = "咬击"
	card3.cost = 1
	card3.owner = enemy
	enemy_deck.append(card3)
	start_battle()

func set_effect_system(_effect_system: EffectSystem):
	effect_system = _effect_system

func start_battle():
	print("战斗开始！")
	next_turn()

func next_turn():
	print("\n=== 第" + str(turn) + "回合 ===")
	print("玩家 HP:" + str(player.hp) + " 敌人 HP:" + str(enemy.hp))
	# 玩家出牌
	if player_deck.size() > 0 and player.hp > 0:
		var card = player_deck.pop_front()
		card.play(enemy, effect_system)
		print("玩家使用了卡牌：" + card.name)
	# 检查敌人是否死亡
	if enemy.hp <= 0:
		print("你赢了！")
		return
	# 敌人出牌
	if enemy_deck.size() > 0 and enemy.hp > 0:
		var card = enemy_deck.pop_front()
		card.play(player, effect_system)
		print("敌人使用了卡牌：" + card.name)
	# 检查玩家是否死亡
	if player.hp <= 0:
		print("你输了！")
		return
	# 回合推进
	turn += 1
	if player_deck.size() > 0 or enemy_deck.size() > 0:
		call_deferred("next_turn")
	else:
		print("战斗结束，双方卡组耗尽。")
