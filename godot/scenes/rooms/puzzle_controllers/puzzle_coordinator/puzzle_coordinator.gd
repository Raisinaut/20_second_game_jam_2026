class_name PuzzleCoordinator
extends Node

signal all_solved(in_order: bool)

var puzzles: Array[Puzzle]
var solved_puzzles: Array[Puzzle]


func _ready() -> void:
	track_puzzles()

func track_puzzles() -> void:
	for i in get_children():
		if i is Puzzle:
			puzzles.append(i)
			connect_signals(i)

func connect_signals(p: Puzzle) -> void:
	p.solved_changed.connect(_on_puzzle_solved_changed.bind(p))

func verify_all_solved() -> void:
	var in_order: bool = true
	if solved_puzzles.size() != puzzles.size():
		return
	for i in puzzles.size():
		if puzzles[i] != solved_puzzles[i]:
			in_order = false
	all_solved.emit(in_order)


# SIGNALS ----------------------------------------------------------------------
func _on_puzzle_solved_changed(state: bool, puzzle: Puzzle) -> void:
	if state == true:
		solved_puzzles.append(puzzle)
	else:
		solved_puzzles.erase(puzzle)
	verify_all_solved()
