extends CharacterBody2D

var cameraRect : Rect2
var halfWidth : float

@export var camera : Camera2D
@onready var collShape2D = $CollisionShape2D

func _ready():
	cameraRect = camera.get_viewport_rect()
	halfWidth = collShape2D.shape.get_rect().size.x / 2 * scale.x

func _process(delta: float) -> void:
	var camStartX = camera.position.x - cameraRect.size.x/2
	var camEndX = camStartX + cameraRect.size.x
	
	if global_position.x - halfWidth < camStartX:
		global_position.x = camStartX + halfWidth
	elif global_position.x + halfWidth > camEndX:
		global_position.x = camEndX - halfWidth

func _physics_process(delta: float) -> void:
	var vel : float = (get_global_mouse_position().x - global_position.x)*10
	velocity.x = vel
	move_and_slide()
