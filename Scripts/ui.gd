extends CanvasLayer

class_name UI

@onready var lost_game_container: CenterContainer = $LostGameContainer

func showCanvas():
	lost_game_container.show()

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
