extends Panel
@export var cadence_name : Label
@export var cadence_description : RichTextLabel
@export var chord_label_container : HBoxContainer
@export var chord_label_object : PackedScene

@export var cadence_damage_previews : Dictionary[Cadence.DAMAGE_CONDITIONS,DamageValuePreview]

var current_cadence : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_cadence(CadencesHandler.get_unlocked_cadence(0))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func next_cadence():
	if CadencesHandler.unlocked_cadences.size()-1 == current_cadence:
		current_cadence = 0
	else:
		current_cadence += 1
	load_cadence(CadencesHandler.get_unlocked_cadence(current_cadence))

func previous_cadence():
	if 0 >= current_cadence:
		current_cadence = CadencesHandler.unlocked_cadences.size()-1
	else:
		current_cadence -= 1
	load_cadence(CadencesHandler.get_unlocked_cadence(current_cadence))

func load_cadence(cadence : Cadence):
	cadence_name.text = cadence.cadence_name
	cadence_description.text = cadence.description
	for i in chord_label_container.get_children():
		i.queue_free()
	
	for chord in cadence.chords:
		var new_chord_label = chord_label_object.instantiate()
		if new_chord_label is ChordLabel:
			new_chord_label.chord_data = chord
		chord_label_container.add_child.call_deferred(new_chord_label)
	print(cadence.damages.keys())
	print(cadence_damage_previews.keys())
	for i in cadence_damage_previews.keys():
		if cadence.damages.keys().has(i):
			cadence_damage_previews[i].damage_value = cadence.damages[i]
			if cadence_damage_previews[i].parent_to_hide_if_irrelevant:
				cadence_damage_previews[i].parent_to_hide_if_irrelevant.visible = true
			else:
				cadence_damage_previews[i].visible = true
		else:
			if cadence_damage_previews[i].parent_to_hide_if_irrelevant:
				cadence_damage_previews[i].parent_to_hide_if_irrelevant.visible = false
			else:
				cadence_damage_previews[i].visible = false
func close() -> void:
	visible = false


func open() -> void:
	visible = true


func pin_current_cadence() -> void:
	CadencesHandler.pinned_cadence = CadencesHandler.unlocked_cadences[current_cadence]
