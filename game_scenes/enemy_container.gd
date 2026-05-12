extends VFlowContainer
class_name EnemyContainer
@export var blank_enemy_object : PackedScene
@export var enemies_array : Array[Enemy]
var array_of_enemy_objects : Array[EnemyObject]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instantiate_enemies()

func instantiate_enemies():
	for i in enemies_array:
		var new_enemy = blank_enemy_object.instantiate()
		if new_enemy is EnemyObject:
			new_enemy.enemy_data = i.duplicate()
			array_of_enemy_objects.append(new_enemy)
			add_child.call_deferred(new_enemy)
		else:
			push_error("new enemy isn't an EnemyObject!")
			new_enemy.queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
