extends CharacterBody2D

class_name Ball
const VELOCITY_LIMIT = 40

@export var ballSpeed = 20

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
	randomize()
	
	#Make the ball move upward
	velocity = Vector2(randf_range(-1,1), randf_range(-1,1)).normalized() * ballSpeed
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * ballSpeed * delta)
	if !collision:
		return
	var collider = collision.get_collider()
	if collider is Brick or collider is Paddle :
		ball_collision(collider)
	else :
		velocity = velocity.bounce(collision.get_normal())
	
	if collider is Brick:
		collider.decreaseLevel()

func ball_collision(collider):
	var ballWidth = collisionShape2d.shape.get_rect().size.x
	var ballCenterX = position.x
	var colliderWidth = collider.getWidth()
	var colliderCenterX = collider.position.x
	var velocityXY = velocity.length()
	var collisionX = (ballCenterX - colliderCenterX) / (colliderWidth/2)
	
	var newVelocity = Vector2.ZERO
	newVelocity.x = velocityXY * collisionX
	
	if collider.get_rid() == lastCollId && collider is Brick:
		newVelocity.x = newVelocity.rotated(deg_to_rad(randf_range(-45,45))).x * 10
	else :
		lastCollId = collider.get_rid()
	
	newVelocity.y = sqrt(absf(velocityXY * velocityXY - newVelocity.x * newVelocity.x)) * (-1 if velocity.y > 0 else 1)
	var speedMultiplier = speedUpFactor if collider is Paddle else 1
	
	velocity = (newVelocity*speedMultiplier).limit_length(VELOCITY_LIMIT)
		
func reset_ball():
	position = startPosition
	velocity = Vector2.ZERO

func on_game_lost():
	reset_ball()
