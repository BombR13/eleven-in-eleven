extends Control

@export var audio_stream_player: AudioStreamPlayer
var mouse_inside = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_panel_mouse_exited() -> void:
	mouse_inside = false

func _on_mouse_entered() -> void:
	mouse_inside = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse") and mouse_inside == true:
		audio_stream_player.play()
