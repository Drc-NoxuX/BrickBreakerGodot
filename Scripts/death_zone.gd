extends Area2D

class_name DeathZone

signal game_lost

@export var ui : UI

func _on_body_entered(body: Node2D) -> void:
	game_lost.emit()
	ui.showCanvas(true)
