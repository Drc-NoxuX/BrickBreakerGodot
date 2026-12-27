extends CanvasLayer

class_name UI

signal pause_game
signal restart

@onready var lost_game_container: CenterContainer = $LostGameContainer
@onready var win_game_container: CenterContainer = $WinGameContainer
@onready var pause_game_container: CenterContainer = $PauseGameContainer
@onready var score: Label = $LostGameContainer/Panel/VBoxContainer/Score
@onready var score2: Label = $WinGameContainer/Panel/VBoxContainer/Score
@onready var score3: Label = $PauseGameContainer/Panel/VBoxContainer/Score
@onready var pause_button: TextureButton = $MarginContainer/PauseButton

@export var soundUnabled : Texture2D
@export var soundEnabled : Texture2D

func showCanvas(loseGame : bool):
	pause_button.hide()
	if loseGame:
		lost_game_container.show()
	else :
		win_game_container.show()

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func setScore(scoreInt : int):
	var scoreText : String = "\n%d" % scoreInt
	score.text = "Score : " + scoreText
	score2.text = "Score : " + scoreText
	score3.text = "Score : " + scoreText

func _on_pause_button_pressed() -> void:
	pause_game_container.show()
	pause_button.hide()
	pause_game.emit()


func _on_return_button_pressed() -> void:
	pause_game_container.hide()
	pause_button.show()
	restart.emit()


func _on_home_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")

func _on_link_button_pressed() -> void:
	OS.shell_open("https://drc-portfolio.pages.dev/")
