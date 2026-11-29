extends Node3D
#     Main
@export var Name = "undefined"
@export var Description = "Lorem ipsum dolor sit amet consectetuer."
@export var SplashScreen = ""
@export var CurrentCamera: Node

#     DragExtents
@export var Automatic = true
@export var Min = Vector3(-59, -2, -49)
@export var Max = Vector3(41, INF, 51)

#     Messages
@export var WinMessage = "You win!"
@export var LoseMessage = "You lost. Try again"

#     Gameplay
@export var HighScoreIsGood = true
@export var RunOnOpen = false
@export var InitialTimerValue = 60.0
@export var InitialScore = 1000
@export var TimerUpAction = 0 # Nothing = 0, Pause = 1, Lose = 2, Draw = 3, Win = 4
@export var TimerAffectsScore = 0 # NoChange = 0, Increase = 1, Decrease = 2

@export var RunState = 0 # Normal = 0, Running = 1, Paused = 2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
