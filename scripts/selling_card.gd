extends Control
class_name SellCard

var fake_not_owned_cards = subtractArr(global.all_cards, global.ownedCards)
var random_texture = fake_not_owned_cards.pick_random()

signal card_bought

@export var card_frame: TextureRect
@onready var label: Label = $TextureRect/Label

var hovering: bool

static func subtractArr(a: Array, b: Array) -> Array:
	var result := []
	var bag := {}
	for item in b:
		if not bag.has(item):
			bag[item] = 0
		bag[item] += 1
	for item in a:
		if bag.has(item):
			bag[item] -= 1
			if bag[item] == 0:
				bag.erase(item)
		else:
			result.append(item)
	return result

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
	var sprite_rect = Rect2(card_frame.global_position, 5*card_frame.texture.get_size())
	return sprite_rect.has_point(mouse_pos)

func _input(event) -> void:
#Detects if mouse is hovering and clicks
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and hovering:
			if global.money >= float(label.text.replace("$", "")):
				global.money -= float(label.text.replace("$", ""))
				global.ownedCards.append(random_texture)
				emit_signal("card_bought")
				self.queue_free()

func _ready() -> void:

	if random_texture.contains("h"):
		label.text = "1$"
	if random_texture.contains("s"):
		label.text = "2$"
	if random_texture.contains("c"):
		label.text = "5$"
	if random_texture.contains("d"):
		label.text = str(randf_range(5, 20)) + "$"
		
	if random_texture.contains("1h"):
		card_frame.texture = global.all_card_textures["1h"]
	if random_texture.contains("2h"):
		card_frame.texture = global.all_card_textures["2h"]
	if random_texture.contains("3h"):
		card_frame.texture = global.all_card_textures["3h"]
	if random_texture.contains("4h"):
		card_frame.texture = global.all_card_textures["4h"]
	if random_texture.contains("5h"):
		card_frame.texture = global.all_card_textures["5h"]
	if random_texture.contains("6h"):
		card_frame.texture = global.all_card_textures["6h"]
	if random_texture.contains("7h"):
		card_frame.texture = global.all_card_textures["7h"]
	if random_texture.contains("8h"):
		card_frame.texture = global.all_card_textures["8h"]
	if random_texture.contains("9h"):
		card_frame.texture = global.all_card_textures["9h"]
	if random_texture.contains("10h"):
		card_frame.texture = global.all_card_textures["10h"]
	if random_texture.contains("11h"):
		card_frame.texture = global.all_card_textures["11h"]
	if random_texture.contains("12h"):
		card_frame.texture = global.all_card_textures["12h"]
	if random_texture.contains("13h"):
		card_frame.texture = global.all_card_textures["13h"]
	if random_texture.contains("1s"):
		card_frame.texture = global.all_card_textures["1s"]
	if random_texture.contains("2s"):
		card_frame.texture = global.all_card_textures["2s"]
	if random_texture.contains("3s"):
		card_frame.texture = global.all_card_textures["3s"]
	if random_texture.contains("4s"):
		card_frame.texture = global.all_card_textures["4s"]
	if random_texture.contains("5s"):
		card_frame.texture = global.all_card_textures["5s"]
	if random_texture.contains("6s"):
		card_frame.texture = global.all_card_textures["6s"]
	if random_texture.contains("7s"):
		card_frame.texture = global.all_card_textures["7s"]
	if random_texture.contains("8s"):
		card_frame.texture = global.all_card_textures["8s"]
	if random_texture.contains("9s"):
		card_frame.texture = global.all_card_textures["9s"]
	if random_texture.contains("10s"):
		card_frame.texture = global.all_card_textures["10s"]
	if random_texture.contains("11s"):
		card_frame.texture = global.all_card_textures["11s"]
	if random_texture.contains("12s"):
		card_frame.texture = global.all_card_textures["12s"]
	if random_texture.contains("13s"):
		card_frame.texture = global.all_card_textures["13s"]
	if random_texture.contains("14c"):
		card_frame.texture = global.all_card_textures["14c"]
	if random_texture.contains("2c"):
		card_frame.texture = global.all_card_textures["2c"]
	if random_texture.contains("3c"):
		card_frame.texture = global.all_card_textures["3c"]
	if random_texture.contains("4c"):
		card_frame.texture = global.all_card_textures["4c"]
	if random_texture.contains("5c"):
		card_frame.texture = global.all_card_textures["5c"]
	if random_texture.contains("6c"):
		card_frame.texture = global.all_card_textures["6c"]
	if random_texture.contains("7c"):
		card_frame.texture = global.all_card_textures["7c"]
	if random_texture.contains("8c"):
		card_frame.texture = global.all_card_textures["8c"]
	if random_texture.contains("9c"):
		card_frame.texture = global.all_card_textures["9c"]
	if random_texture.contains("10c"):
		card_frame.texture = global.all_card_textures["10c"]
	if random_texture.contains("11c"):
		card_frame.texture = global.all_card_textures["11c"]
	if random_texture.contains("12c"):
		card_frame.texture = global.all_card_textures["12c"]
	if random_texture.contains("13c"):
		card_frame.texture = global.all_card_textures["13c"]
	if random_texture.contains("1d"):
		card_frame.texture = global.all_card_textures["1d"]
	if random_texture.contains("2d"):
		card_frame.texture = global.all_card_textures["2d"]
	if random_texture.contains("3d"):
		card_frame.texture = global.all_card_textures["3d"]
	if random_texture.contains("4d"):
		card_frame.texture = global.all_card_textures["4d"]
	if random_texture.contains("5d"):
		card_frame.texture = global.all_card_textures["5d"]
	if random_texture.contains("6d"):
		card_frame.texture = global.all_card_textures["6d"]
	if random_texture.contains("7d"):
		card_frame.texture = global.all_card_textures["7d"]
	if random_texture.contains("8d"):
		card_frame.texture = global.all_card_textures["8d"]
	if random_texture.contains("9d"):
		card_frame.texture = global.all_card_textures["9d"]
	if random_texture.contains("10d"):
		card_frame.texture = global.all_card_textures["10d"]
	if random_texture.contains("11d"):
		card_frame.texture = global.all_card_textures["11d"]
	if random_texture.contains("12d"):
		card_frame.texture = global.all_card_textures["12d"]
	if random_texture.contains("13d"):
		card_frame.texture = global.all_card_textures["13d"]
