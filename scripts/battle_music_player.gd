@tool
extends PanelContainer
class_name MusicPlayer
@onready var delay_timer : Timer = $Timer
@onready var chords_container : HBoxContainer = $ChordsContainerContainer/HBoxContainer
@onready var audiostreamplayer_container : Node = $AudioStreamPlayerContainer
@onready var cadence_label : Label = $CadenceLabel
@export var sample : AudioStream
@export var chord_display_object : PackedScene
@export var chords : Array[ChordData]
const normal_note_for_audio_stream_player : int = 13
const cadence_label_active_color : Color = Color(1,0.2,0,1)
var current_chord : int = 0
var bpm : float = 120


@export_tool_button("Play","Play") var play_button = play 
@export_tool_button("Instantiate Chords","InstanceOptions") var instantiate_chords_button = instantiate_chords

var potential_cadences : Array[CadenceHandlerClass.CADENCES]
var cadence_progress : Dictionary[CadenceHandlerClass.CADENCES,int]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cadence_label.modulate.a = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var decay = delta
	cadence_label.modulate.r = move_toward(cadence_label.modulate.r,0,decay)
	cadence_label.modulate.g = move_toward(cadence_label.modulate.g,0,decay)
	cadence_label.modulate.b = move_toward(cadence_label.modulate.b,0,decay)
	cadence_label.modulate.a = move_toward(cadence_label.modulate.a,0,decay)
	

func play():
	current_chord = 0
	play_chord_id(0)

func play_chord_id(chord_id : int):
	if chord_id == 0:
		$CadenceLabel.text = "no cadences"
		potential_cadences = CadencesHandler.unlocked_cadences
		
	var chords_found : int = 0
	for i in chords_container.get_children():
		if i is ChordDisplay:
			if chords_found == chord_id:
				play_chord(i)
				break
			
			chords_found += 1
	

func play_chord(chord : ChordDisplay):
	for i in audiostreamplayer_container.get_children():
		i.queue_free()
	for i in potential_cadences:
		if CadencesHandler.cadence_dictionary[i].chords[cadence_progress.get(i,0)].is_equivalent_for_cadence(chord.chord_data):
			cadence_progress.set(i,cadence_progress.get(i,0)+1)
			if cadence_progress.get(i,0) >= CadencesHandler.cadence_dictionary[i].chords.size():
				cadence_progress.erase(i)
				invoke_cadence(i)
		else:
			cadence_progress.erase(i)
	var noteID = 0
	for i in chord.note_array:
		var audio : AudioStreamPlayer = AudioStreamPlayer.new()
		audio.stream = sample
		audiostreamplayer_container.add_child(audio)
		audio.pitch_scale = 1.05946**(i-normal_note_for_audio_stream_player) 
		audio.play.call_deferred()
	
	delay_timer.start(MusicGlobals.get_beats(chord.chord_data.length)/(bpm/60.0))


func _on_timer_timeout() -> void:
	current_chord += 1
	play_chord_id(current_chord)

func instantiate_chords() -> void:
	for i in chords_container.get_children():
		i.queue_free()
	
	for c in chords:
		var new_chord_display = chord_display_object.instantiate()
		if new_chord_display is ChordDisplay:
			chords_container.add_child.call_deferred(new_chord_display)
			new_chord_display.chord_data = c
		else:
			new_chord_display.queue_free()


func delete_last_chord() -> void:
	chords.pop_back()
	instantiate_chords()

func clear() -> void:
	chords = []
	instantiate_chords()

func invoke_cadence(cadence_to_invoke : CadenceHandlerClass.CADENCES):
	cadence_label.text = CadencesHandler.cadence_dictionary[cadence_to_invoke].cadence_name
	cadence_label.modulate = cadence_label_active_color
