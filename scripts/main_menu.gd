extends Control

@onready var label: Label = $Label
@onready var start_button: Button = $"start button"
@onready var item_list: ItemList = $ItemList
@onready var deck_button: Button = $"deck button"
@onready var shop_button: Button = $"shop button"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@export var sell_card: PackedScene
@export var card_container: VBoxContainer


var deckBuilderOpen := false
var first_selected = null
var second_selected = null
var selection_log := []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$AudioStreamPlayer2.play()
	
	for i in range(5):
		var sell_card_instance = sell_card.instantiate()
		sell_card_instance.card_bought.connect(on_card_bought)
		card_container.add_child(sell_card_instance)
	
	for item in global.ownedCards:
		item_list.add_icon_item(global.all_card_textures[item])
	
	item_list.hide()
	item_list.scale = Vector2(2,2)
	shop_button.hide()

func item_list_has_texture(texture: Texture2D) -> bool:
	for i in item_list.item_count:
		if item_list.get_item_icon(i) == texture:
			return true
	return false


func on_card_bought() :
	$BuySound.play()
	for item in global.ownedCards:
		if not item_list_has_texture(global.all_card_textures[item]):
			item_list.add_icon_item(global.all_card_textures[item])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = str(global.money) + "$"


func _on_button_pressed() -> void:
	for item in item_list.get_selected_items():
		global.firstCards.append(global.all_card_textures.find_key(item_list.get_item_icon(item))) 
	
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
	


func _on_button_2_button_up() -> void:
	start_button.hide()
	label.hide()
	deck_button.hide()
	$ScrollContainer.hide()
	
	item_list.show()
	shop_button.show()
	global.firstCards.clear()


func _on_shop_button_button_up() -> void:
	start_button.show()
	label.show()
	deck_button.show()
	$ScrollContainer.show()
	
	item_list.hide()
	shop_button.hide()
	
	
	

func _on_item_list_multi_selected(index: int, selected: bool) -> void:
	if selected:
		if not selection_log.has(index):
			selection_log.append(index)
	else:
		selection_log.erase(index)
		
func _on_item_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
	audio_stream_player.play()
	if item_list.get_selected_items().size() > global.cardMax:
		item_list.deselect(item_list.get_selected_items()[item_list.get_selected_items().find(selection_log[0])])
		selection_log.remove_at(0)
