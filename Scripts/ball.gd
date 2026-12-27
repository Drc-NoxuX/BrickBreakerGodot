extends CharacterBody2D

class_name Ball
const VELOCITY_LIMIT = 800
const MAX_ANGLE = 60

@export var ballSpeed : float = 400.0

var speedUpFactor = 1.05
var startPosition : Vector2

@export var deathZone : DeathZone
@onready var collisionShape2d: CollisionShape2D = $CollisionShape2D
@export var brickSpawner : BrickSpawner

var lastCollId
var shouldUpgradeSpeed = false

signal ball_collide

func _ready() -> void:
	startPosition = position
	deathZone.game_lost.connect(on_game_lost)
	brickSpawner.score_upgrade.connect(upgradeSpeed)
	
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
	ball_collide.emit()

func ball_collision(collider):
	var velocityXY = velocity.length()
	if shouldUpgradeSpeed:
		velocityXY = minf(velocityXY * speedUpFactor, VELOCITY_LIMIT)
		shouldUpgradeSpeed = false
	
	var collisionX = (global_position.x - collider.global_position.x) / (collider.getWidth() / 2)
	collisionX = clampf(collisionX, -0.85, 0.85)
	
	var newVelocity = Vector2.ZERO
	newVelocity.x = velocityXY * collisionX
	newVelocity.y = sqrt(velocityXY * velocityXY - newVelocity.x * newVelocity.x) * (-1 if velocity.y > 0 else 1)
	
	velocity = newVelocity
		
func reset_ball():
	position = startPosition
	velocity = Vector2.ZERO
	shouldUpgradeSpeed = false

func on_game_lost():
	reset_ball()

func upgradeSpeed():
	shouldUpgradeSpeed = true
