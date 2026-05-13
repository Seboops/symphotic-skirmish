extends Control
class_name EnemyInfoMenu

@export var enemy_data : Enemy
@export var preview_texture : TextureRect
@export var title : Label
@export var description : RichTextLabel
@export var status_bars : VBoxContainer
@export var multipliers_container : VBoxContainer
@export var statuses_container : VFlowContainer

@export var status_bar_object : PackedScene
@export var status_object : PackedScene
@export var multiplier_label_object : PackedScene

@export var battlefield : Battlefield

var displaying_player : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()

func update(new_enemy_data : Enemy = null, is_player : bool = false):
	if new_enemy_data:
		enemy_data = new_enemy_data
	displaying_player = is_player
	title.text = enemy_data.enemy_name
	preview_texture.texture = enemy_data.sprite_frames.get_frame_texture("idle",0)
	description.text = enemy_data.enemy_description
	instantiate_status_bars()
	instantiate_statuses()
	instantiate_multipliers()

func instantiate_multipliers():
	for i in multipliers_container.get_children():
		i.queue_free()
	for i in enemy_data.damage_multipliers.keys():
		if enemy_data.damage_multipliers[i] != 1:
			var new_label = multiplier_label_object.instantiate()
			if new_label is Label:
				multipliers_container.add_child.call_deferred(new_label)
				new_label.text = DamageValue.damage_type_names[i] + ": " + str(enemy_data.damage_multipliers[i]) + "x" 
			else:
				new_label.queue_free()
				push_error("New Label Is Not A Label!")

func instantiate_statuses():
	for i in statuses_container.get_children():
		i.queue_free()
	for i in enemy_data.statuses.keys():
		if enemy_data.statuses[i]:
			var new_status_object = status_object.instantiate()
			if new_status_object is InfoStatusIndicator:
				statuses_container.add_child.call_deferred(new_status_object)
				new_status_object.displayed_text = enemy_data.status_names[i]

func instantiate_status_bars():
	for i in status_bars.get_children():
		i.queue_free()
	
	add_status_bar("Health",enemy_data.health,enemy_data.max_health)
	add_status_bar("Sadness",enemy_data.sadness_points,enemy_data.constitution)
	

func add_status_bar(name : String, value : float, max_value : float):
	var new_status_bar = status_bar_object.instantiate()
	if new_status_bar is InfoStatusBar:
		status_bars.add_child.call_deferred(new_status_bar)
		new_status_bar.displayed_text = name + ": " + str(value)
		new_status_bar.amount_zero_to_hundred = (value/max_value) * 100
	else:
		new_status_bar.queue_free()

func back_button():
	if displaying_player:
		battlefield.open_select_enemy_menu()
	else:
		battlefield.open_action_menu()
