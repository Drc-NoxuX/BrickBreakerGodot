extends CanvasLayer

class_name UI

@onready var lost_game_container: CenterContainer = $LostGameContainer
@onready var win_game_container: CenterContainer = $WinGameContainer

func showCanvas(loseGame : bool):
	if loseGame:
		lost_game_container.show()
	else :
		win_game_container.show()

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
