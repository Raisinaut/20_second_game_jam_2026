extends Node

signal setting_changed(section: String, key, String, value: Variant)

var settings_filepath: String = "user://settings.cfg"
var current_config := ConfigFile.new()


func _ready() -> void:
	#_load_config(current_config)
	_set_default_config(current_config)


func _load_config(config: ConfigFile) -> bool:
	# Load data from a file.
	var err = config.load(settings_filepath)
	
	# If the file didn't load, ignore it.
	if err != OK:
		print("Config file didn't load.")
	else:
		print("Config file loaded successfully.")
	
	return err == OK


func _set_default_config(config: ConfigFile) -> void:
	# Store default values.
	config.set_value("gameplay", "look_sensitivity", 0.5)
	config.set_value("gameplay", "look_smoothing", 0.5)
	
	# Save it to a file (overwrite if already exists).
	config.save(settings_filepath)
	
	print("Config file set to default.")


func get_value(section: String, key: String) -> Variant:
	return current_config.get_value(section, key)

func set_value(section: String, key: String, value: Variant) -> void:
	current_config.set_value(section, key, value)
	# Emit signal
	setting_changed.emit(section, key, value)
