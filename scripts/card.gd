extends Control

@onready var card_sprites: AnimatedSprite2D = $"card sprites"

@export var audio_stream_player: AudioStreamPlayer

var mouse_inside = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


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
		
		if card_sprites.animation.contains("c"):
			global.points = global.points*int(card_sprites.animation.replace("c", ""))
