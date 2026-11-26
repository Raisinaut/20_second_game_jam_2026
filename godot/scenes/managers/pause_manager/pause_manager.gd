extends CanvasLayer

var opened: bool = false: set = set_opened
var menu_tween: Tween = null
var default_tween_duration: float = 1.0
var max_menu_displacement: float = 0.1

@onready var menu: PanelContainer = %Menu


func _ready() -> void:
	initialize()

func initialize() -> void:
	close(false)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and !event.is_echo():
		opened = not opened

func open(tween: bool = true) -> void:
	get_tree().paused = true
	if tween:
		tween_menu_displacement(0.0)
	else:
		set_menu_displacement(0.0)

func close(tween: bool = true) -> void:
	get_tree().paused = false
	if tween:
		tween_menu_displacement(max_menu_displacement)
	else:
		set_menu_displacement(max_menu_displacement)


# ANIMATION --------------------------------------------------------------------
func set_menu_displacement(amount: float) -> void:
	menu.offset_transform_position_ratio.y = amount

func tween_menu_displacement(amount: float, duration: float = default_tween_duration) -> Tween:
	if menu_tween: menu_tween.kill()
	menu_tween = create_tween()
	menu_tween.tween_property(menu, "offset_transform_position_ratio:y", amount, duration)
	return menu_tween


# SETTERS ----------------------------------------------------------------------
func set_opened(state: bool) -> void:
	opened = state
	if opened:
		open()
	else:
		close()
