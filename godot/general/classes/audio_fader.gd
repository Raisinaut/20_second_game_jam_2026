class_name AudioFader
extends Node

@onready var stream_player = get_parent()

var initial_volume: float = 0.0
var vol_tween: Tween = null

func _ready() -> void:
	initial_volume = stream_player.volume_db

func tween_player_volume(to_value) -> void:
	if vol_tween: vol_tween.kill()
	vol_tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	vol_tween.tween_property(stream_player, "volume_db", to_value, 3.0)

func reset_player_volume() -> void:
	stream_player.volume_db = initial_volume
