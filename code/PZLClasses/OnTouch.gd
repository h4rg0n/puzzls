extends Node3D
#     Main
@export var Action = 0 # Nothing = 0, Pause = 1, Lose = 2, Draw = 3, Win = 4
@export var Sound = 0 # NoSound = 0, Boing = 1, Bomb = 2, Break = 3, Click = 4, Clock = 5, Drop = 6, Page = 7, Ping = 8, Snap = 9, Splat = 10, Step = 11, StepOn = 12, Swoosh = 13, Victory = 14
@export var ChangeScore = 0
@export var ChangeTimer = 0
@export var SingleShot = true
@export var KeywordFilter = 0 # Include = 0, Exclude = 1
@export var TouchesToTrigger = 1
@export var UniqueObjectsToTrigger = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
