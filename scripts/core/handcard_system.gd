extends RefCounted
class_name HandcardSystem

var hand = []
var exhaust_pile = []
var deck = [] # 牌库，预留
var discard_pile = [] # 弃牌堆，预留

func add_card(card):
	hand.append(card)

func remove_card(card):
	if card in hand:
		hand.erase(card)

func move_to_exhaust(card):
	remove_card(card)
	exhaust_pile.append(card)

func copy_card(card, dest: String = "hand"):
	var new_card = card.duplicate()
	if dest == "hand":
		hand.append(new_card)
	elif dest == "deck":
		deck.append(new_card)
	elif dest == "exhaust":
		exhaust_pile.append(new_card)
	elif dest == "discard":
		discard_pile.append(new_card)

func get_hand():
	return hand

func get_exhaust_pile():
	return exhaust_pile

# 预留接口
func draw_cards(amount: int):
	pass

func discard_cards(amount: int):
	pass
