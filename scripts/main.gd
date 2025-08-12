extends Node

@export var UIRoot: Node

func _ready():
	var game_core = load("res://scripts/core/gameCore.gd").new()
	print("main.gd: GameCore 已加载，游戏启动。");
	loadUI()

func loadUI():
	var uiscene = preload("res://scenes/ui/uiRoot.tscn").instantiate()
	if UIRoot != null:
		UIRoot.add_child(uiscene)
	else:
		get_tree().get_root().add_child(uiscene)
