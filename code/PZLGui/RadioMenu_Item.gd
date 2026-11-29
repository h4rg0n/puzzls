extends Button
@export var ItemID = 0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(doThing)

func doThing():
	$"../..".CurrentlyChosen = ItemID


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if ItemID == $"../..".CurrentlyChosen:
		disabled = true
	else:
		disabled = false
