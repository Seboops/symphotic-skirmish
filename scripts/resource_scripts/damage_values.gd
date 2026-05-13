extends Resource
class_name DamageValue


#don't forget to add functionality to enemy.gd
enum DAMAGE_TYPES {NORMAL_DAMAGE,SADNESS_POINTS}

const damage_type_names : Dictionary[DAMAGE_TYPES,String] = {DAMAGE_TYPES.NORMAL_DAMAGE:"Normal Damage",
DAMAGE_TYPES.SADNESS_POINTS:"Sadness"}

@export var damages : Dictionary[DAMAGE_TYPES,float]


func add_with_damage_value(add_with : DamageValue):
	for i in add_with.damages.keys():
		damages.set(i,damages.get(i,0) + add_with.damages[i]) 
