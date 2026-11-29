extends TileMapLayer

# References
@export var Snake: Node2D
@export var Apple: PackedScene

# Variables
var direction: Vector2i = Vector2i(1, 0)
var current_board_position: Vector2i = Vector2i.ONE
var cumulative_time: float = 0
var apples: Array[Node2D] = []

# Constants
const MAX_WIDTH: int = 10
const MAX_HEIGHT: int = 10
const TICK_RATE: float = 0.4

func _ready() -> void:
	Snake.position = map_to_local(current_board_position)
	
func _physics_process(delta):
	get_inputs()
	if cumulative_time > TICK_RATE:
		move_snake(Vector2i(clampi(current_board_position.x + direction.x, 0, MAX_WIDTH - 1), clampi(current_board_position.y + direction.y, 0, MAX_HEIGHT - 1)))
		cumulative_time = 0
	cumulative_time += delta
	
	if apples.is_empty():
		spawn_apple(Vector2i(randi() % MAX_WIDTH, randi() % MAX_HEIGHT))	

func get_inputs():
	if Input.is_action_just_pressed("ui_right"):
		direction = Vector2i(1, 0)
	elif Input.is_action_just_pressed("ui_left"):
		direction = Vector2i(-1, 0)
	elif Input.is_action_just_pressed("ui_up"):
		direction = Vector2i(0, -1)
	elif Input.is_action_just_pressed("ui_down"):
		direction = Vector2i(0, 1)
	
func move_snake(_position):
	for apple in apples.filter(func(x): local_to_map(x.position) != _position):
		print(apple)		
	Snake.position = map_to_local(_position)
	current_board_position = _position
	
func spawn_apple(_position):
	var apple_instance = Apple.instantiate()
	apple_instance.position = map_to_local(_position)
	add_child(apple_instance)
	apples.append(apple_instance)
	
	
		
	
