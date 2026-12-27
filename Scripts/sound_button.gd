extends TextureButton

class_name SoundButton

@export var soundEnable : Texture2D
@export var soundUnable : Texture2D

var bus : int = AudioServer.get_bus_index("Master")

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # marche aussi pendant la pause
	add_to_group("sound_buttons")
	if not pressed.is_connected(_on_pressed):
		pressed.connect(_on_pressed)
	refresh()

func _on_pressed() -> void:
	AudioServer.set_bus_mute(bus, not AudioServer.is_bus_mute(bus))
	get_tree().call_group("sound_buttons", "refresh")

func refresh() -> void:
	if AudioServer.is_bus_mute(bus):
		texture_normal = soundUnable
	else:
		texture_normal = soundEnable
