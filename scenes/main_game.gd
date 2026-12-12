extends Control

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var label: Label = $Label
@onready var label_2: Label = $Label2

var amountOfTimer := 11.0
var timer := 11.0
var failed := false
var points := 0
var nextGoal := 11

@export var FailButton = preload("res://scenes/homeButton.tscn")
@export var Card = preload("res://scenes/card.tscn")

func spawnFailButton():
	var obj = FailButton.instantiate()
	obj.position = Vector2i(910, 540)
	add_child(obj)

func spawnCard():
	var obj = Card.instantiate()
	obj.position = Vector2i(910, 540)
	add_child(obj)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if global.cardMax != 11:
		get_node("11 card max").hide()
	if global.cardMax != 22:
		get_node("22 card max").hide()
	if global.cardMax != 33:
		get_node("33 card max").hide()
	audio_stream_player.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if points == nextGoal and failed == false:
		audio_stream_player.play()
		timer = amountOfTimer
		nextGoal = nextGoal*10+1
		global.money += global.moneyPQ
	
	if rich_text_label.focus_entered and failed == false:
		timer -= 0.016666666666666
	
	if timer <= 0:
		failed = true
	
	if failed == true:
		spawnFailButton()
	
	rich_text_label.text = "timer: " + str(round(timer))
	label.text = "points: " + str(points)
	label_2.text = "goal: " + str(nextGoal)


func _on_button_pressed() -> void:
	points += 1
