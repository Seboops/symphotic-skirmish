extends Node
class_name CadenceHandlerClass
@export var cadence_dictionary : Dictionary[CADENCES,Cadence]
enum CADENCES {NONE=-1,PLAGAL,HALF,FALLING_FOUR}
@export var cadence_array : Array[CADENCES]
var unlocked_cadences : Array[CADENCES] = [CADENCES.PLAGAL,CADENCES.HALF,CADENCES.FALLING_FOUR]




var pinned_cadence : CADENCES = CADENCES.NONE:
	set(new_value):
		if pinned_cadence != new_value:
			pinned_cadence = new_value
			pinned_cadence_changed.emit(new_value)

signal pinned_cadence_changed(new_value : CADENCES)

func get_unlocked_cadence(id : int) -> Cadence:
	return cadence_dictionary[unlocked_cadences[id]]
