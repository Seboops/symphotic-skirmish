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
