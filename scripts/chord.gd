extends Resource
class_name ChordData

@export var key : MusicGlobals.KEYS
@export var length : MusicGlobals.BEATS = MusicGlobals.BEATS.QUARTER
@export var triad : MusicGlobals.TRIADS = MusicGlobals.TRIADS.MAJOR
#added notes
@export var add_sixth : bool
@export var add_seventh : bool
@export var add_major_seventh : bool
@export var add_flat_ninth : bool
@export var add_ninth : bool 

## supported values: 1-7
@export var nashville_number : int = 1
@export var is_flat : bool

func is_equivalent_for_cadence(other_chord : ChordData):
	if (other_chord.triad == triad and 
	other_chord.add_sixth == add_sixth and 
	other_chord.add_seventh == add_seventh and
	other_chord.add_major_seventh == add_major_seventh and
	other_chord.add_flat_ninth == add_flat_ninth and
	other_chord.add_ninth == add_ninth and
	other_chord.nashville_number == nashville_number and
	other_chord.is_flat == is_flat):
		return true
	else: return false
