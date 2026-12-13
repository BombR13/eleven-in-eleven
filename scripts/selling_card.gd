extends Control
class_name SellCard

signal card_bought

@export var card_frame: TextureRect

var hovering: bool

func _process(_delta):
	if is_mouse_over_card():
		hovering = true
		card_frame.scale = Vector2(1.2, 1.2)
	else:
		hovering = false
		card_frame.scale = Vector2(1, 1)

#Detects if mouse is over card sprite
func is_mouse_over_card() -> bool:
	var mouse_pos: Vector2 = get_global_mouse_position()
	var sprite_rect = Rect2(card_frame.global_position, card_frame.texture.get_size())
	return sprite_rect.has_point(mouse_pos)

func _input(event) -> void:
#Detects if mouse is hovering and clicks
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and hovering:
			emit_signal("card_bought")
			#Delete card
			self.queue_free()

func _ready() -> void:
	var fake_all_cards = global.all_cards
	for obj in global.ownedCards:
		if global.all_cards.has(global.ownedCards[obj]):
			print("yo")
	card_frame.texture
