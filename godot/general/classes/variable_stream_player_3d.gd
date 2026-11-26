@tool
class_name VariableStreamPlayer3D
extends AudioStreamPlayer3D

@export_tool_button("Test") var test_action = test
@export var audio_files : Array[AudioStream] = []
@export_range(0.00, 0.10, 0.01) var pitch_variance = 0.0
@export var base_pitch = 1.0

var bag: Array[AudioStream] = []

var rng = RandomNumberGenerator.new()


func _ready():
	rng.randomize()

func play_random():
	randomize_stream()
	play()

func randomize_stream():
	if bag.is_empty():
		refill_bag()
	stream = bag.pop_back()
	pitch_scale = base_pitch + rng.randf_range(-pitch_variance, pitch_variance)

func choose_random_pitch():
	pitch_scale = base_pitch + rng.randf_range(-pitch_variance, pitch_variance)

func test():
	if not Engine.is_editor_hint():
		return
	randomize_stream()
	play()

func refill_bag() -> void:
	bag = audio_files.duplicate()
	bag.shuffle()
