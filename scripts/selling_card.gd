extends Control
class_name SellCard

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
			if global.money > float(label.text.replace("$", "")):
				global.money -= float(label.text.replace("$", ""))
				emit_signal("card_bought")
				self.queue_free()

func _ready() -> void:
	var fake_not_owned_cards = subtractArr(global.all_cards, global.ownedCards)
	var random_texture = fake_not_owned_cards.pick_random()
	
	if random_texture.contains("h"):
		label.text = "1$"
	if random_texture.contains("s"):
		label.text = "2$"
	if random_texture.contains("c"):
		label.text = "5$"
	if random_texture.contains("d"):
		label.text = str(randf_range(5, 20)) + "$"
		
	if random_texture.contains("Ah"):
		card_frame.texture = global.all_card_textures[0]
	if random_texture.contains("2h"):
		card_frame.texture = global.all_card_textures[1]
	if random_texture.contains("3h"):
		card_frame.texture = global.all_card_textures[2]
	if random_texture.contains("4h"):
		card_frame.texture = global.all_card_textures[3]
	if random_texture.contains("5h"):
		card_frame.texture = global.all_card_textures[4]
	if random_texture.contains("6h"):
		card_frame.texture = global.all_card_textures[5]
	if random_texture.contains("7h"):
		card_frame.texture = global.all_card_textures[6]
	if random_texture.contains("8h"):
		card_frame.texture = global.all_card_textures[7]
	if random_texture.contains("9h"):
		card_frame.texture = global.all_card_textures[8]
	if random_texture.contains("10h"):
		card_frame.texture = global.all_card_textures[9]
	if random_texture.contains("Jh"):
		card_frame.texture = global.all_card_textures[10]
	if random_texture.contains("Qh"):
		card_frame.texture = global.all_card_textures[11]
	if random_texture.contains("Kh"):
		card_frame.texture = global.all_card_textures[12]
	if random_texture.contains("As"):
		card_frame.texture = global.all_card_textures[13]
	if random_texture.contains("2s"):
		card_frame.texture = global.all_card_textures[14]
	if random_texture.contains("3s"):
		card_frame.texture = global.all_card_textures[15]
	if random_texture.contains("4s"):
		card_frame.texture = global.all_card_textures[16]
	if random_texture.contains("5s"):
		card_frame.texture = global.all_card_textures[17]
	if random_texture.contains("6s"):
		card_frame.texture = global.all_card_textures[18]
	if random_texture.contains("7s"):
		card_frame.texture = global.all_card_textures[19]
	if random_texture.contains("8s"):
		card_frame.texture = global.all_card_textures[20]
	if random_texture.contains("9s"):
		card_frame.texture = global.all_card_textures[21]
	if random_texture.contains("10s"):
		card_frame.texture = global.all_card_textures[22]
	if random_texture.contains("Js"):
		card_frame.texture = global.all_card_textures[23]
	if random_texture.contains("Qs"):
		card_frame.texture = global.all_card_textures[24]
	if random_texture.contains("Ks"):
		card_frame.texture = global.all_card_textures[25]
	if random_texture.contains("Ac"):
		card_frame.texture = global.all_card_textures[26]
	if random_texture.contains("2c"):
		card_frame.texture = global.all_card_textures[27]
	if random_texture.contains("3c"):
		card_frame.texture = global.all_card_textures[28]
	if random_texture.contains("4c"):
		card_frame.texture = global.all_card_textures[29]
	if random_texture.contains("5c"):
		card_frame.texture = global.all_card_textures[30]
	if random_texture.contains("6c"):
		card_frame.texture = global.all_card_textures[31]
	if random_texture.contains("7c"):
		card_frame.texture = global.all_card_textures[32]
	if random_texture.contains("8c"):
		card_frame.texture = global.all_card_textures[33]
	if random_texture.contains("9c"):
		card_frame.texture = global.all_card_textures[34]
	if random_texture.contains("10c"):
		card_frame.texture = global.all_card_textures[35]
	if random_texture.contains("Jc"):
		card_frame.texture = global.all_card_textures[36]
	if random_texture.contains("Qc"):
		card_frame.texture = global.all_card_textures[37]
	if random_texture.contains("Kc"):
		card_frame.texture = global.all_card_textures[38]
	if random_texture.contains("Ad"):
		card_frame.texture = global.all_card_textures[39]
	if random_texture.contains("2d"):
		card_frame.texture = global.all_card_textures[40]
	if random_texture.contains("3d"):
		card_frame.texture = global.all_card_textures[41]
	if random_texture.contains("4d"):
		card_frame.texture = global.all_card_textures[42]
	if random_texture.contains("5d"):
		card_frame.texture = global.all_card_textures[43]
	if random_texture.contains("6d"):
		card_frame.texture = global.all_card_textures[44]
	if random_texture.contains("7d"):
		card_frame.texture = global.all_card_textures[45]
	if random_texture.contains("8d"):
		card_frame.texture = global.all_card_textures[46]
	if random_texture.contains("9d"):
		card_frame.texture = global.all_card_textures[47]
	if random_texture.contains("10d"):
		card_frame.texture = global.all_card_textures[48]
	if random_texture.contains("Jd"):
		card_frame.texture = global.all_card_textures[49]
	if random_texture.contains("Qd"):
		card_frame.texture = global.all_card_textures[50]
	if random_texture.contains("Kd"):
		card_frame.texture = global.all_card_textures[51]
