extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("11 card max").hide()
	get_node("22 card max").hide()
	get_node("33 card max").hide()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
