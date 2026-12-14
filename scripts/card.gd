extends Control

@onready var card_sprites: AnimatedSprite2D = $"card sprites"
@onready var panel: Panel = $Panel


var mouse_inside = false

signal six_d_tween
signal lebron
signal card_noise

func resize_panel(new_size: Vector2) -> void:
	panel.position = panel.position-new_size/2
	panel.custom_minimum_size = new_size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if global.cardMax == 11:
		card_sprites.scale = Vector2(3.2,3.2)
		custom_minimum_size = Vector2(160, 224)
		resize_panel(Vector2(160, 224))




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_panel_mouse_exited() -> void:
	mouse_inside = false

func _on_mouse_entered() -> void:
	mouse_inside = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_mouse") and mouse_inside == true:
		
		
		emit_signal("card_noise")
		if global.cards_on_screen.has(position):
			global.cards_on_screen.erase(card_sprites.animation)
		
		if card_sprites.animation.contains("c"):
			global.points = global.points*int(card_sprites.animation.replace("c", ""))
		
		if card_sprites.animation.contains("h"):
			global.points = global.points + int(card_sprites.animation.replace("h", ""))
		
		if card_sprites.animation.contains("s"):
			global.points = global.points - int(card_sprites.animation.replace("s", ""))
		
		if card_sprites.animation.contains("d"):
			if int(card_sprites.animation.replace("d", "")) > 9 :
				if card_sprites.animation.contains("10"):
					global.points += 110
				if card_sprites.animation.contains("11"):
					global.moneyToAddAfter *= 11
				if card_sprites.animation.contains("12"):
					var digits = []
					
					for ch in str(global.points):
						digits.append(ch)
					
					digits.sort()
					global.points = int("".join(digits))
				if card_sprites.animation.contains("13"):
					lebron.emit()
					hide()
			else:
				if card_sprites.animation.contains("1"):
					global.points = snappedi(global.points, 11)
				if card_sprites.animation.contains("2"):
					global.points = round(global.points*1.5)
				if card_sprites.animation.contains("3"):
					global.amountOfTimer += 3
				if card_sprites.animation.contains("4"):
					pass
				if card_sprites.animation.contains("5"):
					pass
				if card_sprites.animation.contains("6"):
					emit_signal("six_d_tween")
				if card_sprites.animation.contains("7"):
					if randi_range(0, 100) >= 97:
						global.amountOfTimer = 111
					else:
						pass
				if card_sprites.animation.contains("8"):
					global.money += 8
				if card_sprites.animation.contains("9"):
					var fake_points : float = global.points
					fake_points = float(pow(round(sqrt(fake_points)),2))
					global.points = int(fake_points)
		self.queue_free()
	elif event.is_action_pressed("right_mouse") and mouse_inside == true:
		emit_signal("card_noise")
		self.queue_free()
