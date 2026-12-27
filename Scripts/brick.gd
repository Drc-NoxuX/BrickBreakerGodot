extends RigidBody2D

class_name Brick

signal brick_destroyed

var level = 1

@onready var sprite2d: Sprite2D = $Sprite2D
@onready var collisionShape2d: CollisionShape2D = $CollisionShape2D

var sprites : Array[Texture2D] = [
	preload("uid://naq8thpp5ib2"),
	preload("uid://coj5viivgn6pv"),
	preload("uid://dxbnftoe8kk0m"),
	preload("uid://x3c8gkhw3htw"),
	preload("uid://duvx54s55bkvs"),
	preload("uid://1p0q1jdn7cyp"),
	preload("uid://cb51b0nxndwio"),
	preload("uid://3f8em6va54ho"),
	preload("uid://beieao7r2m03y")
]

func getSize():
	return sprite2d.get_rect().size * sprite2d.scale.abs()

func getWidth():
	return collisionShape2d.shape.get_rect().size.x

func getSpritesLength():
	return sprites.size()

func set_level(newLevel : int):
	level = newLevel
	sprite2d.texture = sprites[newLevel - 1]
	
func decreaseLevel():
	if level > 1:
		set_level(level-1)
	else :
		despawn()
	
func despawn():
	collisionShape2d.disabled = true
	queue_free()
	brick_destroyed.emit()
