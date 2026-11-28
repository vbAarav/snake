extends TileMapLayer

# References
@export var Snake: Node2D
@export var Apple: PackedScene

# Variables
var direction: Vector2i = Vector2i(1, 0)
var current_board_position: Vector2i = Vector2i.ONE
var cumulative_time: float = 0

# Constants
const MAX_WIDTH: int = 10
const MAX_HEIGHT: int = 10
const TICK_RATE: float = 0.4

func _ready() -> void:
	Snake.position = map_to_local(current_board_position)
	
	var apple_instance = Apple.instantiate()
	apple_instance.position = map_to_local(Vector2i(4, 4))
	add_child(apple_instance)
	
func _physics_process(delta):
	get_inputs()
	move_snake()
	cumulative_time += delta	

func get_inputs():
	if Input.is_action_just_pressed("ui_right"):
		direction = Vector2i(1, 0)
	elif Input.is_action_just_pressed("ui_left"):
		direction = Vector2i(-1, 0)
	elif Input.is_action_just_pressed("ui_up"):
		direction = Vector2i(0, -1)
	elif Input.is_action_just_pressed("ui_down"):
		direction = Vector2i(0, 1)
	
func move_snake():
	if cumulative_time > TICK_RATE:
		current_board_position = Vector2i(clampi(current_board_position.x + direction.x, 0, MAX_WIDTH - 1), clampi(current_board_position.y + direction.y, 0, MAX_HEIGHT - 1))
		Snake.position = map_to_local(current_board_position)
		cumulative_time = 0
		
	
