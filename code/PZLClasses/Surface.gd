extends Area3D
#     Main
@export var Name = "Surface" # %Side% + "Surface"

@export var SurfaceType = 0 # Smooth = 0, Bumps = 1, Hinge = 2, Motor = 3, SteppingMotor = 4
@export var SurfaceInput = 0 # NoInput = 0, LeftTread = 1, RightTread = 2, Steer = 3, Throtle = 4, UpDown = 5, Action1 = 6, Action2 = 7, Action3 = 8, Action4 = 9, Action5 = 10, Constant = 11, Sin = 12

@export var ParamA = 0.5
@export var ParamB = 0.5

@export var GridX = 1
@export var GridZ = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SurfaceCollider.shape = $SurfaceCollider.shape.duplicate()


#overlap detect and joint code


#overlap

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$StudsAdorn.count_x = GridX
	$StudsAdorn.count_z = GridZ
	
	$StudsAdorn.set_instance_shader_parameter("albedo", $"..".Color3)
	
	$SurfaceCollider.shape.size = Vector3((GridX - 0.2), 0.125, (GridZ - 0.2))
	
	
	
	if SurfaceType == 1:
		$StudsAdorn.visible = not $"..".Transparent
		$HingeAdorn.visible = false
		$HingeAdorn/MotorAdorn.visible = false
	elif SurfaceType == 2:
		$StudsAdorn.visible = false
		$HingeAdorn.visible = true
		$HingeAdorn/MotorAdorn.visible = false
	elif SurfaceType == 3:
		$StudsAdorn.visible = false
		$HingeAdorn.visible = true
		$HingeAdorn/MotorAdorn.visible = true
	elif SurfaceType == 4:
		$StudsAdorn.visible = false
		$HingeAdorn.visible = true
		$HingeAdorn/MotorAdorn.visible = true
	else:
		$StudsAdorn.visible = false
		$HingeAdorn.visible = false
		$HingeAdorn/MotorAdorn.visible = false
		
	
