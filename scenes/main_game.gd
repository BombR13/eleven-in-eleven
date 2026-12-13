extends Control

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var label: Label = $Label
@onready var label_2: Label = $Label2
@onready var _22_card_max: Panel = $"22 card max"
@onready var _33_card_max: Panel = $"33 card max"
@onready var _11_card_max: Panel = $"11 card max"
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var video_stream_player: VideoStreamPlayer = $VideoStreamPlayer



var timer := 11.0
var failed := false
var nextGoal := 11
const cardExceptposition := ["304, 528",]
var _fail_once = true
var mouse_last_pos : Vector2
var mouse_in_blue := false
var dont_for_lebron := false
var last_frame_playing := false
var cards_on_screen := []

const FailButton = preload("res://scenes/homeButton.tscn")
const Card = preload("res://scenes/card.tscn")

func spawnFailButton():
	
	var obj = FailButton.instantiate()
	obj.position = Vector2i(910, 540)
	add_child(obj)
	
func spawnCard(int1:, int2:, card: String):
	var card_obj = Card.instantiate()
	card_obj.six_d_tween.connect(sixDTween)
	card_obj.lebron.connect(Lebron)
	card_obj.get_node("card sprites").animation = card
	cards_on_screen.append(card)
	
	card_obj.position = Vector2i(int1, int2)
	add_child(card_obj)



func _on_texture_rect_mouse_entered() -> void:
	mouse_in_blue = true
func _on_texture_rect_mouse_exited() -> void:
	mouse_in_blue = false

func Lebron() :
	dont_for_lebron = true
	get_tree().call_group("disapear for lebron", "hide")
	$Panel2.show()
	video_stream_player.show()
	video_stream_player.play()
	audio_stream_player.stop()

func sixDTween() :
	var tween = create_tween()
	var tween2 = create_tween()
	tween.tween_property(sprite_2d, "position:x", -51, 0.5)
	tween2.tween_property($Sprite2D/TextureRect, "position:x", -51, 0.5)
	sprite_2d.position = Vector2i(1921, 540)
	$Sprite2D/TextureRect.position = Vector2i(1921, 540)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	print(global.firstCards)
	
	if global.cardMax == 11:
		if global.firstCards.is_empty():
			var fake_owned_cards = global.ownedCards.duplicate()
			fake_owned_cards.shuffle()
			for i in min(11, global.ownedCards.size()):
				global.firstCards.append(fake_owned_cards[i])
		if global.firstCards.size() <=5:
			var increase_x = 384
			print(global.firstCards)
			for i in global.firstCards.size():
				spawnCard(increase_x, 640, str(global.firstCards[i]))
				increase_x += 288
		if 11 >= global.firstCards.size() and global.firstCards.size() >= 6:
			var increase_x = 384
			for i in 4:
				spawnCard(increase_x, 640, str(global.firstCards[i]))
				increase_x += 288
			
			
	
	video_stream_player.hide()
	
	if global.cardMax != 11:
		get_node("11 card max").hide()
	if global.cardMax != 22:
		get_node("22 card max").hide()
	if global.cardMax != 33:
		get_node("33 card max").hide()
	audio_stream_player.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	
	if video_stream_player.finished and last_frame_playing == true :
		$Panel2.hide()
		$Panel.show()
	
	if global.points == nextGoal and failed == false:
		audio_stream_player.play()
		timer = global.amountOfTimer
		nextGoal = nextGoal*10+1
		global.moneyToAddAfter += global.moneyPQ
	
	if abs(mouse_last_pos - get_local_mouse_position()) >= Vector2(2,2):
		if mouse_in_blue == true:
			global.points = nextGoal
	mouse_last_pos = get_local_mouse_position()
	
	if rich_text_label.focus_entered and failed == false:
		timer -= 0.016666666666666
	
	
	if timer <= 0 and dont_for_lebron == false:
		failed = true
	
	if failed == true and _fail_once == true:
		spawnFailButton()
		global.points = 0
		global.money += global.moneyToAddAfter
		_fail_once = false
	
	if global.points == 1111111111111111111:
		global.points = 0
		nextGoal = 11
	
	rich_text_label.text = "timer: " + str(round(timer))
	label.text = "points: " + str(global.points)
	label_2.text = "goal: " + str(nextGoal)
	
	if video_stream_player.is_playing():
		last_frame_playing = true


func _on_button_pressed() -> void:
	global.points += 1
