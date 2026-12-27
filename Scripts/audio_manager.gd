extends Node

@onready var background_music: AudioStreamPlayer = $BackgroundMusic
@onready var ball_sound: AudioStreamPlayer = $BallSound

@onready var ball: Ball = $"../Ball"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ball.ball_collide.connect(_on_ball_collide)


func _on_ball_collide():
	ball_sound.play()
