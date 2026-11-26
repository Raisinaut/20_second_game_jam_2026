extends PanelContainer

@onready var instructions = %Instructions
@onready var distortion: TextureRect = %Distortion
@onready var distortion_shader: ShaderMaterial = distortion.material
@onready var chant_sfx: AudioStreamPlayer = $ChantSFX
@onready var audio_fader: AudioFader = $ChantSFX/AudioFader


var max_distortion: float = 0.025
var max_tint_alpha: float = 0.5
var distortion_tween: Tween = null
var animating: bool = false

func _ready() -> void:
	stop_effects()

func stop_effects() -> void:
	distortion.hide()
	animate_distortion(0, 0)

func animate() -> void:
	if animating:
		return
	# Play sfx
	audio_fader.reset_player_volume()
	chant_sfx.play()
	# Animate
	animating = true
	distortion.show()
	animate_distortion(1.0, 1.5)
	instructions.reset_all_alphas()
	await instructions.animate()
	# Fade out sfx
	audio_fader.tween_player_volume(-45.0)
	await animate_distortion(0.0, 1.5).finished
	distortion.hide()
	animating = false

func get_distortion_amount() -> float:
	return 1.0 - get_distortion_strength() / max_distortion


# ANIMATION --------------------------------------------------------------------
func animate_distortion(to_value: float, duration: float) -> Tween:
	var initial_strength = get_distortion_strength()
	var initial_tint_alpha = get_distortion_tint()
	var mapped_tint_alpha = lerp(0.0, max_tint_alpha, to_value)
	var new_tint = Color(get_distortion_tint(), mapped_tint_alpha)
	if distortion_tween: distortion_tween.kill()
	distortion_tween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	distortion_tween.tween_method(set_distortion_strength, initial_strength, to_value, duration)
	distortion_tween.parallel().tween_method(set_distortion_tint_alpha, initial_tint_alpha, new_tint, duration)
	return distortion_tween


# SHADER METHODS ---------------------------------------------------------------
func set_distortion_strength(value: float) -> void:
	var mapped_value: float = lerp(0.0, max_distortion, value)
	distortion_shader.set_shader_parameter("refraction_strength", mapped_value)

func get_distortion_strength() -> float:
	return distortion_shader.get_shader_parameter("refraction_strength")

func set_distortion_tint_alpha(color: Color) -> void:
	distortion_shader.set_shader_parameter("water_tint", color)

func get_distortion_tint() -> Color:
	return distortion_shader.get_shader_parameter("water_tint")
