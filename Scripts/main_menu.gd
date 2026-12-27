extends Control

@onready var background_music: AudioStreamPlayer = $AudioManager/BackgroundMusic
@export var soundButton : SoundButton

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_portfolio_pressed() -> void:
	OS.shell_open("https://drc-portfolio.pages.dev/")


func _on_credit_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/credit.tscn")
