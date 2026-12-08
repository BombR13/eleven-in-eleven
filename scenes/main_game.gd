extends Node2D

@onready var rich_text_label: RichTextLabel = $RichTextLabel

var timer := 11.0
var failed := false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if global.cardMax != "11":
		get_node("11 card max").hide()
	if global.cardMax != "22":
		get_node("22 card max").hide()
	if global.cardMax != "33":
		get_node("33 card max").hide()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if rich_text_label.focus_entered and failed == false:
		timer -= 0.016666666666666
	if timer <= 0:
		failed = true
	rich_text_label.text = str(round(timer))
	
