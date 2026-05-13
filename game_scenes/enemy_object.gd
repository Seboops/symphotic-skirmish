extends Control
class_name EnemyObject
@onready var animated_sprite_2d : AnimatedSprite2D = $AnimatedSprite2D
@export var enemy_data : Enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_data.health = enemy_data.max_health
	animated_sprite_2d.sprite_frames = enemy_data.sprite_frames
	animated_sprite_2d.play("idle")
	enemy_data.on_dead.connect(die)
	enemy_data.on_revived.connect(revive)
	custom_minimum_size = enemy_data.custom_minimum_size
	animated_sprite_2d.position = enemy_data.sprite_offset_position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func die():
	animated_sprite_2d.play("dead")
func revive():
	animated_sprite_2d.play("idle")
