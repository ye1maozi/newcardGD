extends Node

func _ready():
	print("[Test] testMain.gd ready. 可通过 run_battle_test() 触发测试。")
	call_deferred("run_battle_test")

func run_battle_test():
	print("[Test] 开始自动化战斗测试...")
	var game_core = GameCore.instance
	print("[Test] 调用 battle_manager.start_battle() ...")
	game_core.battle_manager.start_battle()
	print("[Test] battle_manager.start_battle() 已触发，详见输出日志。")
