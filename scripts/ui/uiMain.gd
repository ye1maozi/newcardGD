extends Control

func _ready():
	var btn = $Button
	btn.connect("pressed", Callable(self, "_on_test_button_pressed"))
	add_child(btn)

func _on_test_button_pressed():
	print("[UI] 打开 ExampleTest 测试场景...")
	var test_scene = preload("res://scenes/tree/exampleTest.tscn").instantiate()
	get_tree().get_root().add_child(test_scene)
