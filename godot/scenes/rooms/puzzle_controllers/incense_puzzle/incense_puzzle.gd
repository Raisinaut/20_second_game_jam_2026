extends Puzzle

@export var target: Array[String] = []

@onready var incenses = get_tree().get_nodes_in_group("scent_puzzle")

var current_scents: Array[String] = []


func _ready() -> void:
	connect_element_signals()

func connect_element_signals() -> void:
	for i: Incense in incenses:
		i.tree_exited.connect(_on_incense_tree_exited.bind(i))
		i.started_burning.connect(_on_incense_started_burning)
		i.stopped_burning.connect(_on_incense_stopped_burning)


# INPUT RESULTS ----------------------------------------------------------------
## Checks the current array against the target array
func current_is_valid() -> bool:
	target.sort()
	current_scents.sort()
	return target == current_scents

func correct() -> void:
	#print("Correct solution: ", name)
	pass

func incorrect() -> void:
	#print("Incorrect solution: ", name)
	pass

func validate() -> void:
	if current_is_valid():
		correct()
		solved = true
	else:
		incorrect()
		solved = false


# SIGNALS ----------------------------------------------------------------------
func _on_incense_started_burning(scent: String) -> void:
	current_scents.append(scent)
	#print("Added scent: ", scent)
	#print("Current scents: ", current_scents)
	validate()

func _on_incense_stopped_burning(scent: String) -> void:
	current_scents.erase(scent)
	#print("Removed scent: ", scent)
	#print("Current scents: ", current_scents)
	validate()

func _on_incense_tree_exited(i: Incense) -> void:
	incenses.erase(i)
	current_scents.erase(i.scent)
