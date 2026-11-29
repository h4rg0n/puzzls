extends Node3D
#     Main
@export var Name = "Model"

#     Item
@export var Offset = Vector3.ZERO
@export var Rotation = Vector3.ZERO
@export var CanSelect = true
@export var CanUngroup = true
@export var NameShown = false
@export var Controllable = true

#     Character
@export var IsACharacter = false
@export var Posture = 1 # Sit = 0, Stand = 1, Climb = 2
@export var Head: Node
@export var UpperBody: Node
@export var LowerBody: Node
@export var LeftLeg: Node
@export var RightLeg: Node
@export var LeftArm: Node
@export var RightArm: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
