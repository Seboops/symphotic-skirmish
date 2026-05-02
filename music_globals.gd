extends Node
class_name MusicGlobals
enum BEATS {SIXTEENTH,EIGHTH,QUARTER,DOTTED_QUARTER,HALF,DOTTED_HALF,WHOLE}
enum TRIADS {MAJOR,MINOR,DIMINISHED,AUGMENTED,SUSPENDED}
enum KEYS {C,C_SHARP,D,E_FLAT,E,F,F_SHARP,G,A_FLAT,A,B_FLAT,B}

const nashville_number_to_half_steps_from_key : Dictionary[int,int] = {1:0,2:2,3:4,4:5,5:7,6:9,7:11}
const nashville_number_supports_flatting : Dictionary[int,bool] = {1:false,2:true,3:true,4:false,5:true,6:true,7:true}
const in_scale : Array[bool] = [true,false,true,false,true,true,false,true,false,true,false,true]

## returns an array of bools. 
##Each entry in the array represents either a space or a line.
##The first entry is a Low C (the first C below middle C)
## The last entry is a High A (Above the C above middle C)
static func get_note_bool_array(root_from_low_C : int, triad : TRIADS, added_sixth : bool, added_seventh : bool, added_major_seventh : bool, added_flat_ninth : bool, added_ninth : bool) -> Array[bool]:
	var note_array : Array[bool]
	note_array.resize(34)
	note_array[root_from_low_C] = true
	var triad_third_offset : int
	match triad:
		TRIADS.MAJOR, TRIADS.AUGMENTED:
			triad_third_offset = 4
		TRIADS.MINOR, TRIADS.DIMINISHED:
			triad_third_offset = 3
	note_array[root_from_low_C + triad_third_offset] = true
	var triad_fifth_offset : int
	match triad:
		TRIADS.MAJOR, TRIADS.MINOR:
			triad_fifth_offset = 7
		TRIADS.DIMINISHED:
			triad_fifth_offset = 6
		TRIADS.AUGMENTED:
			triad_fifth_offset = 8
	note_array[root_from_low_C + triad_fifth_offset] = true
	
	if added_sixth:
		note_array[root_from_low_C + 9] = true
	if added_seventh:
		note_array[root_from_low_C + 10] = true
	if added_major_seventh:
		note_array[root_from_low_C + 11] = true
	if added_flat_ninth:
		note_array[root_from_low_C + 14] = true
	if added_ninth:
		note_array[root_from_low_C + 15] = true
	
	return note_array
##This invokes get_note_bool_array 
##but can extract all the necessary 
##information from a ChordData resource.
static func get_note_bool_array_from_chord_data(chord_data : ChordData) -> Array[bool]:
	return get_note_bool_array(13+chord_data.key+nashville_number_to_half_steps_from_key[chord_data.nashville_number] - (1 if chord_data.is_flat else 0),
	chord_data.triad,chord_data.add_sixth,chord_data.add_seventh,chord_data.add_major_seventh,chord_data.add_flat_ninth,chord_data.add_ninth)
static func get_beats(beat : BEATS):
	match beat:
		BEATS.SIXTEENTH:
			return 1/4
		BEATS.EIGHTH:
			return 1/2
		BEATS.QUARTER:
			return 1
		BEATS.DOTTED_QUARTER:
			return 3/2
		BEATS.HALF:
			return 2
		BEATS.DOTTED_HALF:
			return 3
		BEATS.WHOLE:
			return 4
