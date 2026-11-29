extends RigidBody3D
#     Main
@export var Name = "Block"
@export var Keywords: Array[String] = []
@export var Color3 = Color(0.5, 0.5, 0.5)

#     Item
@export var Offset = Vector3.ZERO
@export var Rotation = Vector3.ZERO
@export var Velocity = Vector3.ZERO
@export var RotVel = Vector3.ZERO
@export var CanCollide = true
@export var Anchored = false
@export var CanSelect = true
@export var NameShown = false
@export var Transparent = false

#     Part
@export var Shape = 0 # Block = 0, Ball = 1, Cylinder = 2
@export var Size = Vector3(2, 3, 4)
@export var Friction = 0.3
@export var Elasticity = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$BlockMesh.mesh = $BlockMesh.mesh.duplicate()
	$BallMesh.mesh = $BallMesh.mesh.duplicate()
	$CylinderMesh.mesh = $CylinderMesh.mesh.duplicate()
	

	$BlockCollider.shape = $BlockCollider.shape.duplicate()
	$BallCollider.shape = $BallCollider.shape.duplicate()

#onTouch

func _on_body_entered(body: Node):
	if body is RigidBody3D:
		pass

#onTouch

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# visuals
	$NameTag.text = Name

	if NameShown == true:
		$NameTag.visible = true
	else:
		$NameTag.visible = false

	$TopSurface.position.y = (Size.y / 2) 
	$TopSurface.GridX = Size.x
	$TopSurface.GridZ = Size.z
	
	$BottomSurface.position.y = (Size.y / 2) * -1
	$BottomSurface.GridX = Size.x
	$BottomSurface.GridZ = Size.z
	
	$BackSurface.position.z = (Size.z / 2) 
	$BackSurface.GridX = Size.x
	$BackSurface.GridZ = Size.y
	
	$FrontSurface.position.z = (Size.z / 2) * -1
	$FrontSurface.GridX = Size.x
	$FrontSurface.GridZ = Size.y
	
	$RightSurface.position.x = (Size.x / 2) 
	$RightSurface.GridX = Size.z
	$RightSurface.GridZ = Size.y
	
	$LeftSurface.position.x = (Size.x / 2) * -1
	$LeftSurface.GridX = Size.z
	$LeftSurface.GridZ = Size.y


	set_collision_layer_value(1, CanCollide)

	# runtime check so physics engages and not get overwritten by initial conditions
	if $"/root/Application".CurrentWorkspace.RunState == 1 and $"/root/Application".CurrentWorkspace.name == "RuntimeLevel" :
		freeze = Anchored
	else:
		freeze = true
		position = Offset
		rotation_degrees = Rotation
		linear_velocity = Velocity
		angular_velocity = RotVel
	# stuff

	if position.y <= -8:
		freeze = true
		Anchored = true

	if Shape == 1: # ball
		if Transparent == false:
			$BlockMesh.visible = false
			$BallMesh.visible = true
			$CylinderMesh.visible = false
		else:
			$BlockMesh.visible = false
			$BallMesh.visible = false
			$CylinderMesh.visible = false
		$BallMesh.scale = Size
		Size = Vector3(Size.y, Size.y, Size.y)
		$BallCollider.shape.radius = (Size.y / 2)
		$BallMesh.set_instance_shader_parameter("albedo", Color3)
		$BlockCollider.disabled = true
		$BallCollider.disabled = false
	elif Shape == 2: # cylinder
		if Transparent == false:
			$BlockMesh.visible = false
			$BallMesh.visible = false
			$CylinderMesh.visible = true
		else:
			$BlockMesh.visible = false
			$BallMesh.visible = false
			$CylinderMesh.visible = false
		$CylinderMesh.scale = Size
		Size = Vector3(Size.y, Size.y, Size.y)
		$BallCollider.shape.radius = (Size.y / 2)
		$CylinderMesh.set_instance_shader_parameter("albedo", Color3)
		
		$CylinderMesh/Spokes_r/Spoke_y.scale.x = (0.3 / Size.y)
		$CylinderMesh/Spokes_r/Spoke_z.scale.x = (0.3 / Size.y)
		
		$CylinderMesh/Spokes_l/Spoke_y.scale.x = (0.3 / Size.y)
		$CylinderMesh/Spokes_l/Spoke_z.scale.x = (0.3 / Size.y)
		
		$BlockCollider.disabled = true
		$BallCollider.disabled = false
	else:
		if Transparent == false:
			$BlockMesh.visible = true
			$BallMesh.visible = false
			$CylinderMesh.visible = false
		else:
			$BlockMesh.visible = false
			$BallMesh.visible = false
			$CylinderMesh.visible = false
		$BlockMesh.scale = Size
		$BlockCollider.shape.size = Size
		$BlockMesh.set_instance_shader_parameter("albedo", Color3)
		$BlockCollider.disabled = false
		$BallCollider.disabled = true
			
