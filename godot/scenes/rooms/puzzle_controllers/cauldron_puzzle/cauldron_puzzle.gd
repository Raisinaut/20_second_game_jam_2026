extends Puzzle

@export var target: Array[String] = []

var current: Array[String] = []

var cauldron: Cauldron = null


func _ready() -> void:
	if GameManager.cauldron == null:
		GameManager.tracked_cauldron.connect(_on_game_manager_tracked_cauldron)


# INPUT RESULTS ----------------------------------------------------------------
## Checks the current array against the target array
func current_is_valid() -> bool:
	target.sort()
	current.sort()
	print("Compare mixes")
	print("   target:  ", target)
	print("   current: ", current)
	return target == current

func correct() -> void:
	print("Correct solution: ", name)

func incorrect() -> void:
	print("Incorrect solution: ", name)

func validate() -> void:
	if current_is_valid():
		correct()
		solved = true
	else:
		incorrect()
		solved = false


# SIGNALS ----------------------------------------------------------------------
func _on_game_manager_tracked_cauldron(node: Cauldron) -> void:
	cauldron = node
	cauldron.item_added.connect(_on_cauldron_item_added)

func _on_cauldron_item_added(item_data: ItemData) -> void:
	current.append(item_data.item_name)
	validate()
