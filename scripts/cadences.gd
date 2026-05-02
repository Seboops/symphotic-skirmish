extends Node
class_name CadenceHandlerClass
@export var cadence_dictionary : Dictionary[CADENCES,Cadence]
enum CADENCES {REGAL,HALF,FALLING_FOUR}
@export var cadence_array : Array[CADENCES]
var unlocked_cadences : Array[CADENCES] = [CADENCES.REGAL,CADENCES.HALF,CADENCES.FALLING_FOUR]


func get_unlocked_cadence(id : int):
	return cadence_dictionary[unlocked_cadences[id]]
