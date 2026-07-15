extends CharacterBody2D

const TILE_SIZE = 110
const MOVE = 0.5

var direction = Vector2.RIGHT
var timer = 0.0

func _process(delta):
	timer += delta
	if Input.is_action_just_pressed("Up"):
		direction = Vector2.UP
		
	elif Input.is_action_just_pressed("Down"):
		direction = Vector2.DOWN
		
	elif Input.is_action_just_pressed("Right"):
		direction = Vector2.RIGHT
		
	elif Input.is_action_just_pressed("Left"):
		direction = Vector2.LEFT
		
	if timer >= MOVE:
		timer = 0.0
		
		position += direction * TILE_SIZE
	
	position.x = clamp(position.x, 0, 960)
	position.y = clamp(position.y, 0, 540)
