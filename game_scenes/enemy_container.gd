extends VFlowContainer
class_name EnemyContainer
@export var blank_enemy_object : PackedScene
@export var enemies_array : Array[Enemy]
var array_of_enemy_objects : Array[EnemyObject]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemies_array.clear()
	for i in Progression.number_of_enemies_to_spawn_in_encounter:
		enemies_array.append(Progression.get_random_enemy())
	instantiate_enemies()

func instantiate_enemies() -> void:
	for i in enemies_array:
		var new_enemy = blank_enemy_object.instantiate()
		if new_enemy is EnemyObject:
			new_enemy.enemy_data = i.duplicate()
			array_of_enemy_objects.append(new_enemy)
			add_child.call_deferred(new_enemy)
		else:
			push_error("new enemy isn't an EnemyObject!")
			new_enemy.queue_free()

func create_chord_array_from_enemies() -> Array[ChordData]:
	var max_chords : int
	var all_possible_cadences : Array[CadenceHandlerClass.CADENCES]
	for i in get_enemy_data():
		max_chords += i.max_number_of_chords
		for cadence in i.cadences_unlocked:
			if !all_possible_cadences.has(cadence):
				all_possible_cadences.append(cadence)
	var output : Array[ChordData] = []
	var chords_left = max_chords
	while chords_left > 0:
		print("adding chords, chords_left = " + str(chords_left))
		var valid_cadences = all_possible_cadences.filter(func (x : CadenceHandlerClass.CADENCES): return  CadencesHandler.cadence_dictionary[x].chords.size() <= chords_left)
		print(valid_cadences)
		
		if valid_cadences.size() <= 0: break
		var picked_cadence : Cadence = CadencesHandler.cadence_dictionary[valid_cadences.pick_random()]
		output.append_array(picked_cadence.chords)
		if picked_cadence.chords.size() < 1: break
		chords_left -= picked_cadence.chords.size()
		print("chords_left: " + str(chords_left))
	return output

## returns an array of references to all enemies' data, not including dead ones
func get_enemy_data() -> Array[Enemy]:
	var output : Array[Enemy]
	for i in array_of_enemy_objects:
		if !i.enemy_data.dead:
			output.append(i.enemy_data)
	return output

func all_enemy_cadences() -> Array[CadenceHandlerClass.CADENCES]:
	var all_possible_cadences : Array[CadenceHandlerClass.CADENCES]
	for i in get_enemy_data():
		for cadence in i.cadences_unlocked:
			if !all_possible_cadences.has(cadence):
				all_possible_cadences.append(cadence)
	return all_possible_cadences
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
