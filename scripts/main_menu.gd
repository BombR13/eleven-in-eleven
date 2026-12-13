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
	for i in range(5):
		var sell_card_instance = sell_card.instantiate()
		sell_card_instance.card_bought.connect(on_card_bought)
		card_container.add_child(sell_card_instance)
	
	
	item_list.hide()
	item_list.scale = Vector2(2,2)
	shop_button.hide()

func on_card_bought() :
	$BuySound.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = str(global.money) + "$"

func _on_button_pressed() -> void:
	var make_loop := []
	for i in item_list.get_selected_items():
		if i < 14:
			make_loop.append("h")
		if i > 13:
			make_loop.append("s")
		if i > 26:
			make_loop.append("c")
		if i > 39:
			make_loop.append("d")
		make_loop.insert(0, str((i%12)+1))
		if make_loop.has("1") and make_loop.has("c"):
			make_loop.remove_at(0)
			make_loop.insert(0, 14)
		global.firstCards.append("".join(make_loop))
		make_loop.clear()
	
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
	


func _on_button_2_button_up() -> void:
	start_button.hide()
	label.hide()
	deck_button.hide()
	$ScrollContainer.hide()
	
	item_list.show()
	shop_button.show()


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
