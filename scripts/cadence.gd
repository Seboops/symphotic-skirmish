extends Resource
class_name Cadence
@export var cadence_name : String
@export var chords : Array[ChordData]
@export_multiline var description : String

enum DAMAGE_CONDITIONS {
	NORMAL ## Applied when cast inside the song
	,FINALITY ## Applied when cast at the end of the song
	,NORMAL_ALL ## Applied when cast inside the song, targets all enemies
	,FINALITY_ALL ##Applied when cast at the end of the song, targets all enemies
	}

@export_category("Damages")
@export var damages : Dictionary[DAMAGE_CONDITIONS,DamageValue]
