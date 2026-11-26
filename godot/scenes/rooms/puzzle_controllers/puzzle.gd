class_name Puzzle
extends Node

signal just_solved
signal solved_changed

var solved: bool = false : set = set_solved


# SETTERS ----------------------------------------------------------------------
func set_solved(state: bool) -> void:
	if state == true && not solved:
		just_solved.emit() # Emit signal when first solved
	solved = state
	solved_changed.emit(solved)
