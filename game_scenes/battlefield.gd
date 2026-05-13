extends Control
class_name Battlefield

@export var animation_player : AnimationPlayer
@export var music_player : MusicPlayer
@export var enemy_container : EnemyContainer

@export var enemy_selection : EnemySelectionMenu
@export var enemy_info : EnemyInfoMenu
@export var action_select : Control

@export var player : EnemyObject

var selected_enemy : EnemyObject
var player_dead : bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.enemy_data.on_dead.connect(on_player_dead)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func player_attack_finished():
	enemy_selection.visible = false
	enemy_info.visible = false
	action_select.visible = false
	music_player.enemy_cadences_unlocked = enemy_container.all_enemy_cadences()
	music_player.chords = enemy_container.create_chord_array_from_enemies()
	music_player.instantiate_chords()
	print(music_player.chords)
	music_player.play(false,true)

func all_attacks_finished():
	open_select_enemy_menu()

func on_enemy_selected(enemy_object : EnemyObject):
	open_action_menu()
	selected_enemy = enemy_object


func _on_attack_button_pressed() -> void:
	action_select.visible = false
	enemy_selection.visible = false
	enemy_info.visible = false
	
	animation_player.play("battle_to_edit")


func _on_info_button_pressed() -> void:
	open_info_menu(selected_enemy.enemy_data)

## Does damage to the enemy that was selected. 
## if target_player_instead is set to true, it will target the player instead. 
func inflict_damage_upon_selected_enemy(damage : DamageValue, target_player_instead : bool = false):
	if damage == null: return
	if target_player_instead:
		inflict_damage_upon_player(damage)
	else:
		selected_enemy.enemy_data.inflict_damage(damage)

## Does damage to all enemies on the battlefield. 
## if target_player_instead is set to true, it will target the player instead. 
func inflict_damage_upon_all_enemies(damage : DamageValue, target_player_instead : bool = false):
	if damage == null: return
	if target_player_instead:
		inflict_damage_upon_player(damage)
	else:
		for i in enemy_container.get_children():
			if i is EnemyObject:
				i.enemy_data.inflict_damage(damage)

func inflict_damage_upon_player(damage : DamageValue):
	if damage == null: return
	player.enemy_data.inflict_damage(damage)

func open_info_menu(enemy_to_display : Enemy, is_player : bool = false):
	enemy_info.update(enemy_to_display, is_player)
	action_select.visible = false
	enemy_selection.visible = false
	enemy_info.visible = true

func open_action_menu() -> void:
	enemy_selection.visible = false
	enemy_info.visible = false
	action_select.visible = true

func open_select_enemy_menu() -> void:
	enemy_selection.refresh()
	enemy_selection.visible = true
	enemy_info.visible = false
	action_select.visible = false

func on_player_dead():
	player_dead = true


func _on_player_info_pressed() -> void:
	open_info_menu(player.enemy_data,true)
