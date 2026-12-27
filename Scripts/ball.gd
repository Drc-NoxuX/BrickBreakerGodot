extends CharacterBody2D

class_name Ball
const VELOCITY_LIMIT = 40

@export var ballSpeed = 20

var speedUpFactor = 1.05
var startPosition : Vector2

@export var deathZone : DeathZone

func _ready() -> void:
	startPosition = position
	deathZone.game_lost.connect(on_game_lost)
	
func startBall() :
	position = startPosition
	randomize()
	
	#Make the ball move upward
	velocity = Vector2(randf_range(-1,1), randf_range(-1,1)).normalized() * ballSpeed
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * ballSpeed * delta)
	if !collision:
		return
	velocity = velocity.bounce(collision.get_normal())
	var collider = collision.get_collider()
	if collider is Brick:
		collider.decreaseLevel()
		
func reset_ball():
	position = startPosition
	velocity = Vector2.ZERO

func on_game_lost():
	reset_ball()
