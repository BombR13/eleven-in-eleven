extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(global.ownedCards[0])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _input(event) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()
