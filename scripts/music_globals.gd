extends Node
class_name MusicGlobals
enum BEATS {SIXTEENTH,EIGHTH,QUARTER,DOTTED_QUARTER,HALF,DOTTED_HALF,WHOLE}
enum TRIADS {MAJOR,MINOR,DIMINISHED,AUGMENTED,SUSPENDED}
enum KEYS {C,C_SHARP,D,E_FLAT,E,F,F_SHARP,G,A_FLAT,A,B_FLAT,B}

const nashville_number_to_half_steps_from_key : Dictionary[int,int] = {1:0,2:2,3:4,4:5,5:7,6:9,7:11}
const nashville_number_supports_flatting : Dictionary[int,bool] = {1:false,2:true,3:true,4:false,5:true,6:true,7:true}
const nasvhille_number_triad_major : Dictionary[int,TRIADS] = {1:TRIADS.MAJOR,2:TRIADS.MINOR,3:TRIADS.MINOR,4:TRIADS.MAJOR,5:TRIADS.MAJOR,6:TRIADS.MINOR,7:TRIADS.DIMINISHED}
const half_steps_to_line_space_changes : Dictionary[int,int] = {0:0,1:0,2:1,3:1,4:2,5:3,6:3,7:4,8:4,9:5,10:5,11:6}
const nashville_number_texts : Dictionary[int,String] = {1:"I",2:"II",3:"III",4:"IV",5:"V",6:"VI",7:"VII"}


## An array of bools of length 12.
## True means a note with an index of its 
## distance away from the C directly below it
## is in the scale and does not require accidentals.
## (Unless it would require a natural)
## False means it is not in the scale and requires accidentals
## (Unless the same accidental was already used in the measure)
const in_scale : Array[bool] = [true,false,true,false,true,true,false,true,false,true,false,true]

## returns an array of integers.
##Each entry in the array is an integer that represents a note's position.
## 0 is middle C, 1 is Middle C#, 2 is D, -1 is B, etc.
static func get_array_of_notes_away_from_middle_C(root_from_middle_C : int, triad : TRIADS, added_sixth : bool, added_seventh : bool, added_major_seventh : bool, added_flat_ninth : bool, added_ninth : bool) -> Array[int]:
	var note_array : Array[int]
	note_array = [root_from_middle_C]
	var triad_third_offset : int
	match triad:
		TRIADS.MAJOR, TRIADS.AUGMENTED:
			triad_third_offset = 4
		TRIADS.MINOR, TRIADS.DIMINISHED:
			triad_third_offset = 3
		TRIADS.SUSPENDED:
			triad_third_offset = 5
	note_array.append(root_from_middle_C + triad_third_offset)
	var triad_fifth_offset : int
	match triad:
		TRIADS.MAJOR, TRIADS.MINOR, TRIADS.SUSPENDED:
			triad_fifth_offset = 7
		TRIADS.DIMINISHED:
			triad_fifth_offset = 6
		TRIADS.AUGMENTED:
			triad_fifth_offset = 8
	note_array.append(root_from_middle_C + triad_fifth_offset)
	
	if added_sixth:
		note_array.append(root_from_middle_C + 9)
	if added_seventh:
		note_array.append(root_from_middle_C + 10)
	if added_major_seventh:
		note_array.append(root_from_middle_C + 11)
	if added_flat_ninth:
		note_array.append(root_from_middle_C + 14)
	if added_ninth:
		note_array.append(root_from_middle_C + 15)
	
	return note_array

##This invokes get_array_of_notes_away_from_middle_C, 
##but extracts all the necessary 
##information from a ChordData resource.
static func get_note_int_array_from_chord_data(chord_data : ChordData) -> Array[int]:
	if !chord_data:
		return []
	return get_array_of_notes_away_from_middle_C(chord_data.key+nashville_number_to_half_steps_from_key[chord_data.nashville_number] - (1 if chord_data.is_flat else 0),
	chord_data.triad,chord_data.add_sixth,chord_data.add_seventh,chord_data.add_major_seventh,chord_data.add_flat_ninth,chord_data.add_ninth)

static func is_note_from_middle_C_in_scale(note : int) -> bool:
	return in_scale[posmod(note,12)]

static func get_beats(beat : BEATS) -> float:
	match beat:
		BEATS.SIXTEENTH:
			return 0.25
		BEATS.EIGHTH:
			return 0.5
		BEATS.QUARTER:
			return 1
		BEATS.DOTTED_QUARTER:
			return 3.0/2.0
		BEATS.HALF:
			return 2
		BEATS.DOTTED_HALF:
			return 3
		BEATS.WHOLE:
			return 4
	return 0
