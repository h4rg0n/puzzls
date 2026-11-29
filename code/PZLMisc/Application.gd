extends Control
#     Internal
@export var IsZoomed = false
@export var WebBrowsing = false
@export var RootURL = "https://example.com/"
@export var ContentID = "123" # data/get.aspx?id=

@export var CurrentWorkspace: Node
@export var GameMode = 0 # Edit = 0, Play = 1
@export var ConditionSatisfied = 0 # None = 0, Lose = 1, Draw = 2, Win = 3
@export var CurrentTool = 0 # NullTool = 0, GameTool = 1, ArrowTool = 2, PlaceTool = 3, LockTool = 4, FillTool = 5, DropperTool = 6, SurfaceTool = 7
# @export var SelectedInstances: Array[Node] = []
@export var SelectedInstance: Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MainFrame/FullScreenButton.pressed.connect(zoom)
	$MainFrame/HomeButton.pressed.connect(toggleBrowsing.bind(true))


	$MainFrame/NavMenu/MenuGroup/MenuItem.pressed.connect(navigateTo.bind(1)) # home
	$MainFrame/NavMenu/MenuGroup/MenuItem2.pressed.connect(toggleBrowsing.bind(false)) # build, load the baseplate
	$MainFrame/NavMenu/MenuGroup/MenuItem3.pressed.connect(navigateTo.bind(2)) # 
	$MainFrame/NavMenu/MenuGroup/MenuItem4.pressed.connect(navigateTo.bind(3))
	$MainFrame/NavMenu/MenuGroup/MenuItem5.pressed.connect(navigateTo.bind(4))
	$MainFrame/NavMenu/MenuGroup/MenuItem6.pressed.connect(navigateTo.bind(5))
	$MainFrame/NavMenu/MenuGroup/MenuItem7.pressed.connect(navigateTo.bind(6))
	$MainFrame/NavMenu/MenuGroup/MenuItem8.pressed.connect(navigateTo.bind(7))
	$MainFrame/NavMenu/MenuGroup/MenuItem9.pressed.connect(navigateTo.bind(8))
	$MainFrame/NavMenu/MenuGroup/MenuItem10.pressed.connect(navigateTo.bind(9))
	
	$MainFrame/LevelPanel/PlayPanel/PlayMenu/MenuGroup/MenuItem.pressed.connect(toggleBrowsing.bind(true))
	$MainFrame/LevelPanel/PlayPanel/PlayMenu/MenuGroup/MenuItem2.pressed.connect(openForum)
	$MainFrame/LevelPanel/PlayPanel/PlayMenu/MenuGroup/MenuItem3.pressed.connect(openForum)

	# runtime related stuff
	$MainFrame/LevelPanel/RunButton.pressed.connect(runGame)
	$MainFrame/LevelPanel/PauseButton.pressed.connect(pauseGame)
	$MainFrame/LevelPanel/ResetButton.pressed.connect(resetGame)
	# object manipulation
	$MainFrame/LevelPanel/MoveUpSelectionButton.pressed.connect(manipulateObject.bind(0, 1, 1)) # group plays
	$MainFrame/LevelPanel/MoveDownSelectionButton.pressed.connect(manipulateObject.bind(0, 1, -1)) # if it cant move downwards more, play bass.wav
	
	$MainFrame/LevelPanel/RotateSelectionButton.pressed.connect(manipulateObject.bind(1, 1, 90))
	$MainFrame/LevelPanel/TiltSelectionButton.pressed.connect(manipulateObject.bind(1, 0, 90))
	
	$MainFrame/LevelPanel/ShowCardButton.pressed.connect(showCardDialog)
	$MainFrame/LevelPanel/DeleteSelectionButton.pressed.connect(destroyObject)
	
	$MainFrame/LevelPanel/EditPanel/LockButton # toggle switch not button
	
	# camera
	$MainFrame/LevelPanel/EditPanel/ZoomInButton.pressed.connect(manipulateCamera.bind(0, 0, 4)) # exponential 20% closer zoomin OR multiply by 0.8
	$MainFrame/LevelPanel/PlayPanel/ZoomInButton.pressed.connect(manipulateCamera.bind(0, 0, 4))
	
	$MainFrame/LevelPanel/EditPanel/ZoomOutButton.pressed.connect(manipulateCamera.bind(0, 0, -4))
	$MainFrame/LevelPanel/PlayPanel/ZoomOutButton.pressed.connect(manipulateCamera.bind(0, 0, -4))
	
	$MainFrame/LevelPanel/EditPanel/CameraStandButton.pressed.connect(focusCamera)
	$MainFrame/LevelPanel/PlayPanel/CameraStandButton.pressed.connect(focusCamera)
	
	
	$MainFrame/LevelPanel/EditPanel/CameraUpButton.pressed.connect(manipulateCamera.bind(1, 0, 10)) #x
	$MainFrame/LevelPanel/PlayPanel/CameraUpButton.pressed.connect(manipulateCamera.bind(1, 0, 10)) #x
	
	$MainFrame/LevelPanel/EditPanel/CameraDownButton.pressed.connect(manipulateCamera.bind(1, 0, -10)) #x
	$MainFrame/LevelPanel/PlayPanel/CameraDownButton.pressed.connect(manipulateCamera.bind(1, 0,  -10)) #x
	
	$MainFrame/LevelPanel/EditPanel/CameraLeftButton.pressed.connect(manipulateCamera.bind(1, 1, -45)) #y
	$MainFrame/LevelPanel/EditPanel/CameraRightButton.pressed.connect(manipulateCamera.bind(1, 1, 45)) #y
	
	# end
	
func openForum():
	print("test")

func showCardDialog():
	print("to do")

func focusCamera():
	playSound(11)
	print("focus")

func zoomCamera(degree):
	playSound(11)
	print(degree)

func destroyObject():
	playSound(7)
	var contextualObject: Node3D = SelectedInstance
	contextualObject.queue_free()

func manipulateObject(tform, axis, value): #tform is choose if rotate or move
	playSound(4)
	var contextualObject: Node3D = SelectedInstance
	
	if tform == 0:
		if axis == 0:
			contextualObject.Offset.x += value
		elif axis == 1:
			contextualObject.Offset.y += value
		elif axis == 2:
			contextualObject.Offset.z += value
	elif tform == 1:
		if axis == 0:
			contextualObject.Rotation.x += value
		elif axis == 1:
			contextualObject.Rotation.y += value
		elif axis == 2:
			contextualObject.Rotation.z += value
	elif tform == 2: #scale bro
		if axis == 0:
			contextualObject.Scale.x += value
		elif axis == 1:
			contextualObject.Scale.y += value
		elif axis == 2:
			contextualObject.Scale.z += value

func manipulateCamera(tform, axis, value): #tform is choose if rotate or move
	playSound(11)
	var contextualCamera: Node3D = CurrentWorkspace.CurrentCamera
	
	if tform == 0:
		if axis == 0:
			contextualCamera.Offset.x += value
		elif axis == 1:
			contextualCamera.Offset.y += value
		elif axis == 2:
			contextualCamera.Offset.z += value
	elif tform == 1:
		if axis == 0:
			contextualCamera.Rotation.x += value
		elif axis == 1:
			contextualCamera.Rotation.y += value
		elif axis == 2:
			contextualCamera.Rotation.z += value
	elif tform == 2: #scale bro
		if axis == 0:
			contextualCamera.Scale.x += value
		elif axis == 1:
			contextualCamera.Scale.y += value
		elif axis == 2:
			contextualCamera.Scale.z += value

func zoom():
	IsZoomed = not IsZoomed

func toggleBrowsing(yesno):
	WebBrowsing = yesno

func navigateTo(url):
	pass

func playSound(SoundID):
	var newSound = AudioStreamPlayer.new()
	if SoundID == 1: # Boing
		newSound.stream = preload("res://content/sounds/bass.wav")
	elif SoundID == 2: # Bomb
		newSound.stream = preload("res://content/sounds/collide.wav")
	elif SoundID == 3: # Break
		newSound.stream = preload("res://content/sounds/glassbreak.wav")
	elif SoundID == 4: # Click
		newSound.stream = preload("res://content/sounds/switch.wav")
	elif SoundID == 5: # Clock
		newSound.stream = preload("res://content/sounds/clickfast.wav")
	elif SoundID == 6: # Drop
		newSound.stream = preload("res://content/sounds/waterdrop.wav")
	elif SoundID == 7: # Page
		newSound.stream = preload("res://content/sounds/pageturn.wav")
	elif SoundID == 8: # Ping
		newSound.stream = preload("res://content/sounds/electronicpingshort.wav")
	elif SoundID == 9: # Snap
		newSound.stream = preload("res://content/sounds/snap.wav")
	elif SoundID == 10: # Splat
		newSound.stream = preload("res://content/sounds/splat.wav")
	elif SoundID == 11: # Step
		newSound.stream = preload("res://content/sounds/SWITCH3.wav")
	elif SoundID == 12: # StepOn
		newSound.stream = preload("res://content/sounds/flashbulb.wav")
	elif SoundID == 13: # Swoosh
		newSound.stream = preload("res://content/sounds/swoosh.wav")
	elif SoundID == 14: # Victory
		newSound.stream = preload("res://content/sounds/victory.wav")
	else:
		return
	add_child(newSound)
	newSound.finished.connect(newSound.queue_free)
	newSound.play()

func newLevel():
	pass

func loadLevel():
	pass

func saveLevel():
	pass

func runGame(): # if clicking run make a workspace clone and set its runstate to running
	SelectedInstance = null
	
	
	var newWorkspace = CurrentWorkspace.duplicate()
	newWorkspace.name = "RuntimeLevel"
	
	$"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView/Level".position.y = 1000
	$"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView/Level".visible = false
	
	$"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView".add_child(newWorkspace)
	
	CurrentWorkspace = newWorkspace
	
	CurrentWorkspace.RunState = 1

func pauseGame(): # if clicking run pause the workspace clone
	
	SelectedInstance = null
	CurrentWorkspace.RunState = 2

func resetGame(): # delete the new workspace and use the old
	#restore current state
	#return
	
	
	$"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView/Level".position.y = 0
	$"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView/Level".visible = true
	CurrentWorkspace = $"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView/Level"
	
	$"/root/Application/MainFrame/iFrame/PZLApp/3DContainer/3DView/RuntimeLevel".queue_free()
	
	SelectedInstance = null
	CurrentWorkspace.RunState = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/InfoHud".text = CurrentWorkspace.Name + "\n" + CurrentWorkspace.Description + "\n" + "FPS: " + str(Engine.get_frames_per_second())
	$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/ScoreHud".text = "Timer: " + str(CurrentWorkspace.InitialTimerValue) + "\n" + "Score: " + str(CurrentWorkspace.InitialScore)

	$MainFrame/iFrame/PZLApp/ToolPanel.CurrentlyChosen = $MainFrame/LevelPanel/EditPanel/EditRadioMenu.CurrentlyChosen

	if IsZoomed == true:
		$MainFrame.offset_left = -4
		$MainFrame.offset_top = -4
		$MainFrame.offset_right = 4
		$MainFrame.offset_bottom = 4
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else: 
		$MainFrame.offset_left = 15
		$MainFrame.offset_top = 15
		$MainFrame.offset_right = -15
		$MainFrame.offset_bottom = -15
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

	if WebBrowsing == true:
		$MainFrame/LevelPanel.visible = false
		$MainFrame/iFrame/PZLApp.visible = false
		
		$MainFrame/NavMenu.visible = true
		$MainFrame/iFrame/WorldWideWeb.visible = true
		DisplayServer.window_set_title("Default")
	else:
		$MainFrame/LevelPanel.visible = true
		$MainFrame/iFrame/PZLApp.visible = true
		
		$MainFrame/NavMenu.visible = false
		$MainFrame/iFrame/WorldWideWeb.visible = false
		DisplayServer.window_set_title("Game \"" + CurrentWorkspace.Name + "\"")

	if ConditionSatisfied == 1: # Lose = 1, Draw = 2, Win = 3
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".visible = true
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message/MessageLabel".text = CurrentWorkspace.get("LoseMessage")
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".modulate = Color(1.0, 0.0, 0.0, 1.0)
		
	elif ConditionSatisfied == 2:
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".visible = true
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message/MessageLabel".text = "Draw."
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".modulate = Color(1.0, 1.0, 1.0, 1.0)
		
	elif ConditionSatisfied == 3:
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".visible = true
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message/MessageLabel".text = CurrentWorkspace.get("WinMessage")
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".modulate = Color(0.506, 0.773, 0.09, 1.0)
		
	else:
		$"MainFrame/iFrame/PZLApp/3DContainer/3DView/GuiRoot/Message".visible = false

	if GameMode == 0: # edit
		$MainFrame/LevelPanel/EditPanel.visible = true
		$MainFrame/LevelPanel/PlayPanel.visible = false
	elif GameMode == 1: # play
		$MainFrame/LevelPanel/EditPanel.visible = false
		$MainFrame/LevelPanel/PlayPanel.visible = true

	if $MainFrame/iFrame/PZLApp/ToolPanel.visible == true:
		$"MainFrame/iFrame/PZLApp/3DContainer".offset_bottom = -55
	else:
		$"MainFrame/iFrame/PZLApp/3DContainer".offset_bottom = 0

	if SelectedInstance == null or CurrentWorkspace.RunState == 1: # object manipulation shall not be possible
		$MainFrame/LevelPanel/MoveUpSelectionButton.disabled = true
		$MainFrame/LevelPanel/PlayPanel/CameraStandButton.disabled = true
		$MainFrame/LevelPanel/EditPanel/CameraStandButton.disabled = true
		$MainFrame/LevelPanel/PlayPanel/Block.disabled = true
		$MainFrame/LevelPanel/MoveDownSelectionButton.disabled = true
		$MainFrame/LevelPanel/RotateSelectionButton.disabled = true
		$MainFrame/LevelPanel/TiltSelectionButton.disabled = true
		$MainFrame/LevelPanel/DeleteSelectionButton.disabled = true
		$MainFrame/LevelPanel/EditPanel/LockButton.disabled = true
		$MainFrame/LevelPanel/ShowCardButton.disabled = true
	else:
		$MainFrame/LevelPanel/MoveUpSelectionButton.disabled = false
		$MainFrame/LevelPanel/PlayPanel/CameraStandButton.disabled = false
		$MainFrame/LevelPanel/EditPanel/CameraStandButton.disabled = false
		$MainFrame/LevelPanel/PlayPanel/Block.disabled = false
		$MainFrame/LevelPanel/MoveDownSelectionButton.disabled = false
		$MainFrame/LevelPanel/RotateSelectionButton.disabled = false
		$MainFrame/LevelPanel/TiltSelectionButton.disabled = false
		$MainFrame/LevelPanel/DeleteSelectionButton.disabled = false
		$MainFrame/LevelPanel/EditPanel/LockButton.disabled = false
		$MainFrame/LevelPanel/ShowCardButton.disabled = false

	if CurrentWorkspace.RunState == 0:
		$MainFrame/LevelPanel/RunButton.disabled = false
		$MainFrame/LevelPanel/PauseButton.disabled = true
		$MainFrame/LevelPanel/ResetButton.disabled = true
		$MainFrame/iFrame/PZLApp/ToolPanel.visible = true
	elif CurrentWorkspace.RunState == 1:
		$MainFrame/LevelPanel/RunButton.disabled = true
		$MainFrame/LevelPanel/PauseButton.disabled = false
		$MainFrame/LevelPanel/ResetButton.disabled = false
		$MainFrame/iFrame/PZLApp/ToolPanel.visible = false
	elif CurrentWorkspace.RunState == 2:
		$MainFrame/LevelPanel/RunButton.disabled = false
		$MainFrame/LevelPanel/PauseButton.disabled = true
		$MainFrame/LevelPanel/ResetButton.disabled = false
		$MainFrame/iFrame/PZLApp/ToolPanel.visible = true
