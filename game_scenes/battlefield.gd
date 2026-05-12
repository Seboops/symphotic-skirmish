extends Control
class_name Battlefield

@export var enemy_selection : Control
@export var enemy_info : EnemyInfoMenu
@export var action_select : Control

var selected_enemy : EnemyObject

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_enemy_selected(enemy_object : EnemyObject):
	enemy_selection.visible = false
	enemy_info.visible = false
	action_select.visible = true
	
	selected_enemy = enemy_object


func _on_attack_button_pressed() -> void:
	pass # Replace with function body.


func _on_info_button_pressed() -> void:
	action_select.visible = false
	enemy_selection.visible = false
	enemy_info.update(selected_enemy.enemy_data)
	enemy_info.visible = true
