extends Control

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var label: Label = $Label
@onready var label_2: Label = $Label2
@onready var _22_card_max: Panel = $"22 card max"
@onready var _33_card_max: Panel = $"33 card max"
@onready var _11_card_max: Panel = $"11 card max"

var amountOfTimer := 11.0
var timer := 11.0
var failed := false

var nextGoal := 11
const cardExceptposition := ["304, 528",]

@export var FailButton = preload("res://scenes/homeButton.tscn")
@export var Card = preload("res://scenes/card.tscn")

func spawnFailButton():
	var obj = FailButton.instantiate()
	obj.position = Vector2i(910, 540)
	add_child(obj)
	
func spawnCard(int1:, int2:, card: String):
	var card_obj = Card.instantiate()
	card_obj.get_node("card sprites").animation = card
	if global.cardMax == 11:
		card_obj.custom_minimum_size = Vector2(160, 560)
		card_obj.position = Vector2i(int1, int2)
		add_child(card_obj)
	
	if global.cardMax == 22:
		card_obj.position = Vector2i(int1, int2)
		add_child(card_obj)
	
	if global.cardMax == 33:
		card_obj.position = Vector2i(int1, int2)
		add_child(card_obj)
	
	




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	spawnCard(304, 528, "14c")
	spawnCard(504, 528, "10c")
	
	if global.cardMax != 11:
		get_node("11 card max").hide()
	if global.cardMax != 22:
		get_node("22 card max").hide()
	if global.cardMax != 33:
		get_node("33 card max").hide()
	audio_stream_player.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if global.points == nextGoal and failed == false:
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
	label.text = "points: " + str(global.points)
	label_2.text = "goal: " + str(nextGoal)
	
	
func _on_button_pressed() -> void:
	global.points += 1
