extends CharacterBody2D

class_name Paddle

var cameraRect : Rect2
var halfWidth : float

@export var camera : Camera2D
@onready var collShape2D = $CollisionShape2D

var hasBallStarted = false
@onready var ball = $"../Ball" as Ball

@export var deathZone : DeathZone
@export var brickSpawner : BrickSpawner

var canMove = false

func _ready():
	#Set the camera area
	cameraRect = camera.get_viewport_rect()
	halfWidth = collShape2D.shape.get_rect().size.x / 2 * scale.x
	deathZone.game_lost.connect(on_game_change)
	brickSpawner.win_game.connect(on_game_change)
	brickSpawner.pause_game.connect(on_game_change)
	brickSpawner.restart.connect(on_game_change)
	canMove = true

func getWidth():
	return collShape2D.shape.get_rect().size.x

func _process(delta: float) -> void:
	#Set the border of the camera
	var camStartX = camera.position.x - cameraRect.size.x/2
	var camEndX = camStartX + cameraRect.size.x
	
	#Check if the paddle is reaching a border
	if global_position.x - halfWidth < camStartX:
		global_position.x = camStartX + halfWidth
	elif global_position.x + halfWidth > camEndX:
		global_position.x = camEndX - halfWidth

func _physics_process(delta: float) -> void:
	#Make the paddle follow the mouse cursor on X axes
	if canMove:
		var vel : float = (get_global_mouse_position().x - global_position.x)*10
		velocity.x = vel
		move_and_slide()

func _input(event: InputEvent) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if !hasBallStarted && canMove:
			ball.startBall()
			hasBallStarted = true

func on_game_change():
	canMove = !canMove
	hasBallStarted = false
