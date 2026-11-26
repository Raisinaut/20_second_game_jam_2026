extends Node

signal tracked_cauldron

@onready var win_sfx: VariableStreamPlayer = $WinSFX

var player: Player = null
var cauldron: Cauldron = null: set = set_cauldron


func set_cauldron(node: Cauldron):
	cauldron = node
	tracked_cauldron.emit(cauldron)

func play_win_sfx() -> void:
	win_sfx.play_random()
