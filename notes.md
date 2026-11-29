todo list:


Need the up and down movements to also be keyed
Posted: 30 Jul 2004 10:25 AM
I'm using the arrows for lateral, but I want to also move things up and down with keys,
On it - for now you can use mouse wheel or right mouse drag. This we will document. 



on Keybinds:
	
	
	

class: Application
	Internal
		IsZoomed: false (bool)
		WebBrowsing: false (bool)
		RootURL: "https://example.com/" (string)
		
		
		UploadURL: "data/get.aspx?id=123" (string)
		GameMode: Edit (enum: Edit, Play)
		ConditionSatisfied: None (enum: None, Lose, Draw, Win)
		RunState: Normal (enum: Normal, Running, Paused)
		CurrentTool: NullTool (enum: NullTool, GameTool, ArrowTool, PlaceTool, LockTool, FillTool, DropperTool, SurfaceTool)
		SelectedInstances: null (reference, multiple)

class: Level

	Main
		Name: undefined (string)
		Description: null (string)
		SplashScreen: null (string)
		CurrentCamera: (reference)

	DragExtents
		Automatic: true (bool)
		Min: -59, -2, -49 (Vector3)
		Max: 41, INF, 51 (Vector3)

	Messages
		WinMessage: "You win!" (string)
		LoseMessage: "You lost. Try again" (string)

	Gameplay
		HighScoreIsGood: true (bool)
		RunOnOpen: false (bool)
		InitialTimerValue: 60 (float)
		InitialScore: 1000 (int)
		TimerUpAction: Nothing (enum: Nothing, Pause, Lose, Draw, Win)
		TimerAffectsScore: NoChange (enum: NoChange, Increase, Decrease)


class: Model

	Main
		Name: "Model" (string)

	Item
		Offset: 0, 0, 0 (Vector3)
		Rotation: 0, 0, 0 (Vector3)
		CanSelect: true (bool)
		CanUngroup: true (bool)
		NameShown: false (bool)
		Controllable: true (bool)

	Character
		IsACharacter: false (bool)
		Posture: Stand (enum: Sit, Stand, Climb)
		Head: (reference)
		UpperBody: (reference)
		LowerBody: (reference)
		LeftLeg: (reference)
		RightLeg: (reference)
		LeftArm: (reference)
		RightArm: (reference)


class: HopperBin (can contain only one singular Part OR singular Model as immediate child)

	Main
		Name: "HopperBin" (string)
		Cost: 1 (int)
		Quantity: 0 (int)


class: Part

	Main
		Name: "Block" (string)
		Keywords: (tokens)
		Color: 0.5, 0.5, 0.5 (Color3)

	Item
		Offset: 0, 0, 0 (Vector3)
		Rotation: 0, 0, 0 (Vector3)
		Velocity: 0, 0, 0 (Vector3)
		RotVel: 0, 0, 0 (Vector3)
		CanCollide: true (bool)
		Anchored: false (bool)
		CanSelect: true (bool)
		NameShown: false (bool)
		Transparent: false (bool)

	Part
		Shape: Block (enum: Block, Ball, Cylinder)
		Size: 2, 1, 4 (Vector3)
		Friction: 0.3 (float)
		Elasticity: 0.5 (float)

class: Surface (should only be under a Part)

	Main
		Name: %Side% + "Surface" (string)

		SurfaceType: Smooth (enum: Smooth, Bumps, Hinge, Motor, SteppingMotor)
		SurfaceInput: (enum: NoInput, LeftTread, RightTread, Steer, Throtle, UpDown, Action1, Action2, Action3, Action4, Action5, Constant, Sin)
		ParamA: 0.5 (float)
		ParamB: 0.5 (float)

class: OnTouch (should only be under a Part)

	Main
		Action: Nothing (enum: Nothing, Pause, Lose, Draw, Win)
		Sound: NoSound (enum: NoSound, Boing, Bomb, Break, Click, Clock, Drop, Page, Ping, Snap, Splat, Step, StepOn, Swoosh, Victory)
		ChangeScore: 0 (float)
		ChangeTimer: 0 (float)
		SingleShot: true (bool)
		KeywordFilter: Include (enum: Include, Exclude)
		TouchesToTrigger: 1 (int)
		UniqueObjectsToTrigger: 1 (int)

class: Card (can only be under a Model or Part)

	Main
		Title: "Standard ROBLOX block" (string)
		Description: "Joins on the top and bottom" (string)
		Color: 0.690196, 0.768627, 0.870588 (Color3)
		Image: (content)
		

class: CardRow (can only be under a Card)

	Main
		Title: "Row0" - "Row4" (string)
		Label: null (string)
		Properties: (reference, multiple)
		Min: 1 (float)
		Max: 10 (float)

class: Camera

	Main
		Offset: 0, 0, 0 (Vector3)
		Rotation: 0, 0, 0 (Vector3)
		
		Focus: 0, 0, 0 (Vector3)
		FocusRotation:  0, 0, 0 (Vector3)
		
		CameraSubject: (reference)






anchor offsets:

render

-16
-16
138
16

zoomed
-4
-4
4
4


not zoomed
15
15
-15
-15
