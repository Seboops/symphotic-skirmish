extends Resource
class_name Enemy
enum STATUS {SAD}
const status_names : Dictionary[STATUS,String] = {STATUS.SAD:"Sad"}

@export var max_number_of_chords : int
@export var enemy_name : String
@export_multiline var enemy_description : String
## must have "idle", "attacking", and "dead" animations.
@export var sprite_frames : SpriteFrames
@export var custom_minimum_size : Vector2
@export var sprite_offset_position : Vector2
@export var cadences_unlocked : Array[CadenceHandlerClass.CADENCES]

@export var max_health : float
var health : float
## how many points are needed to create an effect
@export var constitution : float
@export var damage_multipliers : Dictionary[DamageValue.DAMAGE_TYPES,float]

@export var statuses : Dictionary[STATUS,bool]

var sadness_points : float = 0

signal on_dead
signal on_revived
var dead = false



func inflict_damage(damage : DamageValue):
	for key in damage.damages.keys():
		var value = damage.damages.get(key,0) * damage_multipliers.get(key,1)
		
		if statuses.get(STATUS.SAD,false): value *= 1.5
		
		match key:
			DamageValue.DAMAGE_TYPES.NORMAL_DAMAGE:
				health -= value
			DamageValue.DAMAGE_TYPES.SADNESS_POINTS:
				sadness_points += value
	check_for_effects()

func check_for_effects():
	if health <= 0: 
		on_dead.emit()
		dead = true
	else:
		on_revived.emit()
		dead = false
	statuses.set(STATUS.SAD,sadness_points > constitution)
