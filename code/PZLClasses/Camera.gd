extends Camera3D
#     Main
@export var Offset = Vector3.ZERO
@export var Rotation = Vector3.ZERO

@export var Focus = Vector3.ZERO
@export var FocusRotation = Vector3.ZERO
@export var CameraSubject: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = Offset
	
	rotation_degrees = Rotation
