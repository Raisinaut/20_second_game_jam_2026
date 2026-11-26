extends Node3D

@onready var player: Player = %Player
@onready var puzzle_coordinator: PuzzleCoordinator = %PuzzleCoordinator
@onready var balloon_particles: CPUParticles3D = %BalloonParticles
@onready var win_screen: = %WinScreen


enum MouseModes {
	CAMERA,
	CURSOR
}
var mouse_mode = MouseModes.CAMERA : set = set_mouse_mode

func _ready() -> void:
	mouse_mode = mouse_mode
	player.blink_close_finished.connect(_on_player_blink_close_finished)
	puzzle_coordinator.all_solved.connect(_on_puzzle_coordinator_all_solved)

func set_mouse_mode(mode: MouseModes) -> void:
	mouse_mode = mode
	match(mouse_mode):
		MouseModes.CAMERA:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		MouseModes.CURSOR:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


# SIGNALS ----------------------------------------------------------------------
func _on_player_blink_close_finished() -> void:
	get_tree().reload_current_scene()

func _on_puzzle_coordinator_all_solved(in_order: bool) -> void:
	print("All puzzles solved! In order:  ", in_order)
	GameManager.player.stop_blinking()
	GameManager.play_win_sfx()
	balloon_particles.emitting = true
	win_screen.animate()
