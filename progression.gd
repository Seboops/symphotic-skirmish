extends Node
class_name ProgressionClass

enum ENEMIES {RED_EYEBALL}
@export var enemies : Dictionary[ENEMIES,Enemy]


@export var player : Enemy
@export var level_data : Array[Level]
var current_level_id : int

var number_of_enemies_to_spawn_in_encounter : int = 1

func get_current_level() -> Level:
	return level_data[current_level_id]

func get_random_enemy() -> Enemy:
	return enemies[get_current_level().findable_enemies.pick_random()]
