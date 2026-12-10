extends Control

@onready var label: Label = $Label
@onready var start_button: Button = $"start button"

var deckBuilderOpen = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = "money: " + str(global.money) + "$"


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
	


func _on_button_2_button_up() -> void:
	start_button.hide()
	label.hide()
