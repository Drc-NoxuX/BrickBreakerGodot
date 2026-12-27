extends CharacterBody2D

class_name Ball
const VELOCITY_LIMIT = 800
const MAX_ANGLE = 60

@export var ballSpeed : float = 400.0

var speedUpFactor = 1.05
var startPosition : Vector2

@export var deathZone : DeathZone
@onready var collisionShape2d: CollisionShape2D = $CollisionShape2D

var lastCollId

func _ready() -> void:
	startPosition = position
	deathZone.game_lost.connect(on_game_lost)
	
func startBall() :
	position = startPosition
	velocity = Vector2.UP.rotated(deg_to_rad(randf_range(-45,45))) * ballSpeed
	
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if !collision:
		return
	var collider = collision.get_collider()
	if collider is Paddle :
		ball_collision(collider)
	else :
		velocity = velocity.bounce(collision.get_normal())
	
	if collider is Brick:
		collider.decreaseLevel()

func ball_collision(collider):
	var offset = (global_position.x - collider.global_position.x) / (collider.getWidth() /2)
	offset = clamp(offset, -1.0, 1.0)
	
	var speedUpMultiplier = speedUpFactor if collider is Paddle else 1
	var speed = minf(velocity.length() * speedUpMultiplier, VELOCITY_LIMIT)
	velocity = Vector2.UP.rotated(deg_to_rad(offset*MAX_ANGLE)) * speed
		
func reset_ball():
	position = startPosition
	velocity = Vector2.ZERO

func on_game_lost():
	reset_ball()
