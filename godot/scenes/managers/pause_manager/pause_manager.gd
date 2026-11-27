extends CanvasLayer

var opened: bool = false: set = set_opened
var transition_tween: Tween = null
var default_tween_duration: float = 0.3
var max_menu_displacement: float = 0.1
var transition_amount: float = 0.0 : set = set_transition_amount

@onready var content: MarginContainer = %Content
@onready var menu: PanelContainer = %Menu


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	initialize()

func initialize() -> void:
	close(false)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and !event.is_echo():
		opened = not opened
 
func open(tween: bool = true) -> void:
	get_tree().paused = true
	if tween:
		tween_menu_transition(0) 
	else:
		set_transition_amount(0)

func close(tween: bool = true) -> void:
	get_tree().paused = false
	if tween:
		tween_menu_transition(1) 
	else:
		set_transition_amount(1)


# ANIMATION --------------------------------------------------------------------
func set_transition_amount(amount: float) -> void:
	transition_amount = amount
	# Set values
	var y_pos_ratio: float = lerp(0.0, max_menu_displacement, amount)
	var alpha: float = lerp(1.0, 0.0, amount)
	content.offset_transform_position_ratio.y = y_pos_ratio
	menu.modulate.a = alpha

func tween_menu_transition(amount: float, duration: float = default_tween_duration) -> Tween:
	if transition_tween: transition_tween.kill()
	transition_tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	transition_tween.tween_method(set_transition_amount, transition_amount, amount, duration)
	return transition_tween


# SETTERS ----------------------------------------------------------------------
func set_opened(state: bool) -> void:
	opened = state
	if opened:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		open()
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED 
		close()
