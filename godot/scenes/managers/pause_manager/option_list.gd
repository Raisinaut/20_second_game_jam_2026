extends VBoxContainer

var settings: Array = []

func _ready() -> void:
	settings = get_tree().get_nodes_in_group("setting")
	sync_with_config()
	connect_signals()


# SETUP ------------------------------------------------------------------------
func sync_with_config() -> void:
	var config: ConfigFile = ConfigManager.current_config
	print(config.get_sections())
	print(config.get_section_keys("gameplay"))
	for s: Node in settings:
		var value : Variant = config.get_value(get_setting_section(s), get_setting_key(s))
		if value != null:
			apply_setting(s, value)
		else:
			print("No config setting to apply for ", get_setting_descriptors(s))

func apply_setting(s: Node, value: Variant) -> void:
	match s.get_class():
		"Range":
			s.value = value
		"BaseButton":
			s.button_pressed = value

func connect_signals() -> void:
	for s: Node in settings:
		if s.is_class("Range"):
			s.value_changed.connect(_on_setting_changed.bind(s))
		elif s.is_class("BaseButton"):
			s.toggled.connect(_on_setting_changed.bind(s))


# DATA RETRIEVAL ---------------------------------------------------------------
func get_setting_descriptors(s: Node) -> PackedStringArray:
	return s.name.rsplit("-")

func get_setting_section(s: Node) -> String:
	return get_setting_descriptors(s)[0]

func get_setting_key(s: Node) -> String:
	return get_setting_descriptors(s)[1]


# SIGNALS ----------------------------------------------------------------------
func _on_setting_changed(value: Variant, s: Node) -> void:
	print("setting changed")
	ConfigManager.set_value(get_setting_section(s), get_setting_key(s), value)
