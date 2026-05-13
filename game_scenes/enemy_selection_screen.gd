extends HBoxContainer
class_name EnemySelectionMenu
@export var battlefield : Battlefield
@export var enemy_container : EnemyContainer

@export var enemy_selection_button_object : PackedScene

@onready var enemy_selection_container : VFlowContainer = $EnemySelectionContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	refresh()

func refresh():
	for i in enemy_selection_container.get_children():
		i.queue_free()
	for i in enemy_container.array_of_enemy_objects:
		if i is EnemyObject:
			var new_enemy_selection_button = enemy_selection_button_object.instantiate() 
			if new_enemy_selection_button is Button:
				new_enemy_selection_button.text = i.enemy_data.enemy_name
				if i.enemy_data.dead: 
					new_enemy_selection_button.modulate = Color.RED
				new_enemy_selection_button.pressed.connect(func (): battlefield.on_enemy_selected(i))
				new_enemy_selection_button.pressed.connect(on_button_pressed)
				enemy_selection_container.add_child.call_deferred(new_enemy_selection_button)
			else:
				new_enemy_selection_button.queue_free()

func on_button_pressed():
	visible = false

func open():
	visible = true
	refresh()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
