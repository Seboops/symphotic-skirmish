extends Panel
class_name ChordCreator
@onready var tab_bar : TabBar = $TabBar
@onready var add_button : Button = $Add
@export var chord_display : ChordDisplay
@export var chord_player : MusicPlayer
@export var chord_label : ChordLabel
@onready var chord_data : ChordData = ChordData.new()
enum ADDED_NUMBERS {SIXTH,SEVENTH,MAJOR_SEVENTH,FLAT_NINTH,NINTH}
@export var added_number_buttons : Dictionary[ADDED_NUMBERS,Button]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	chord_display.chord_data = chord_data
	chord_label.chord_data = chord_data
	add_button.pressed.connect(add_chord)

func add_chord():
	chord_player.chords.append(chord_data.duplicate())
	chord_player.instantiate_chords()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func update_chord_display():
	chord_display.refresh()
	chord_label.update_both()
	add_button.disabled = false


func set_nashville_number(nashville_number : int):
	chord_data.nashville_number = nashville_number
	chord_data.triad = MusicGlobals.nasvhille_number_triad_major[nashville_number]
	tab_bar.current_tab = {MusicGlobals.TRIADS.MAJOR:0,MusicGlobals.TRIADS.MINOR:1,MusicGlobals.TRIADS.DIMINISHED:2,MusicGlobals.TRIADS.AUGMENTED:3,MusicGlobals.TRIADS.SUSPENDED:4}[chord_data.triad]
	update_chord_display()

func _on_tab_bar_tab_changed(tab: int) -> void:
	chord_data.triad = {0:MusicGlobals.TRIADS.MAJOR,1:MusicGlobals.TRIADS.MINOR,2:MusicGlobals.TRIADS.DIMINISHED,3:MusicGlobals.TRIADS.AUGMENTED,4:MusicGlobals.TRIADS.SUSPENDED}[tab]
	update_chord_display()

func set_added_number(added_number : ADDED_NUMBERS, set_to:bool):
	match added_number:
		ADDED_NUMBERS.SIXTH:
			chord_data.add_sixth = set_to
		ADDED_NUMBERS.SEVENTH:
			chord_data.add_seventh = set_to
			if set_to:
				chord_data.add_major_seventh = false
				added_number_buttons[ADDED_NUMBERS.MAJOR_SEVENTH].button_pressed = false
		ADDED_NUMBERS.MAJOR_SEVENTH:
			chord_data.add_major_seventh = set_to
			if set_to:
				chord_data.add_seventh = false
				added_number_buttons[ADDED_NUMBERS.SEVENTH].button_pressed = false
		ADDED_NUMBERS.FLAT_NINTH:
			chord_data.add_flat_ninth = set_to
			if set_to:
				chord_data.add_ninth = false
				added_number_buttons[ADDED_NUMBERS.NINTH].button_pressed = false
		ADDED_NUMBERS.NINTH:
			chord_data.add_ninth = set_to
			if set_to:
				chord_data.add_flat_ninth = false
				added_number_buttons[ADDED_NUMBERS.FLAT_NINTH].button_pressed = false
	update_chord_display()


func _on_slower_button_pressed() -> void:
	var found_key = false
	for i in MusicGlobals.BEATS.keys():
		if found_key:
			chord_data.length = MusicGlobals.BEATS.get(i)
			update_chord_display()
			return
		if i == MusicGlobals.BEATS.find_key(chord_data.length):
			found_key = true
	#chord_data.length = MusicGlobals.BEATS.keys()[0]

func _on_faster_button_pressed() -> void:
	var keys_reversed = MusicGlobals.BEATS.keys(); keys_reversed.reverse()
	var found_key = false
	for i in keys_reversed:
		if found_key:
			chord_data.length = MusicGlobals.BEATS.get(i)
			update_chord_display()
			return
		if i == MusicGlobals.BEATS.find_key(chord_data.length):
			found_key = true
	#chord_data.length = keys_reversed[0]
