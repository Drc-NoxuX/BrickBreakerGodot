extends Node

class_name BrickSpawner

signal win_game
signal pause_game
signal score_upgrade
signal restart

const COLUMNS = 15
const ROWS = 10

@onready var ball: Ball = $"../Ball"

@export var brickScene : PackedScene
@export var spawnStart : Marker2D

var margin : Vector2 = Vector2(8,8)
var brickCount = 0
var score = 0

@export var ui : UI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn()
	ui.setScore(score)
	ui.pause_game.connect(on_pause_game)
	ui.restart.connect(on_restart_game)

func spawn():
	var testBrick = brickScene.instantiate() as Brick
	add_child(testBrick)
	var brickSize = testBrick.getSize()
	var spritesLength = testBrick.getSpritesLength()
	testBrick.queue_free()
	
	var rowWidth = brickSize.x * COLUMNS + margin.x * (COLUMNS -1)
	var spawnPositionX = (-rowWidth + brickSize.x)/2
	var spawnPositionY = spawnStart.position.y
	
	for i in ROWS :
		for j in COLUMNS :
			var brick = brickScene.instantiate() as Brick
			var x = spawnPositionX + j*(margin.x + brickSize.x)
			var y = spawnPositionY + i*(margin.y + brickSize.y)
			brick.set_position(Vector2(x,y))
			add_child(brick)
			brick.set_level(randi_range(1, spritesLength))
			brick.brick_destroyed.connect(on_brick_destroyed)
			brickCount += 1

func on_brick_destroyed():
	score += 100
	if score % 400 == 0 :
		score_upgrade.emit()
		print("Upgrading")
	ui.setScore(score)
	brickCount -= 1
	if brickCount == 0:
		ball.reset_ball()
		ui.showCanvas(false)
		win_game.emit()

func on_pause_game():
	pause_game.emit()
	ball.reset_ball()

func on_restart_game():
	restart.emit()
