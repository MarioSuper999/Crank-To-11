extends CharacterBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@export var can_move : bool = true
@export_group("Speeds")
@export var base_speed : float = 7.0
@export var smooth_speed := 0.1
@export var smooth_speed_angle := 10
@export var jump_velocity : float = 3
@export_group("Input Actions")
@export var input_left : String = "input_left"
@export var input_right : String = "input_right"
@export var input_up : String = "input_up"
@export var input_down : String = "input_down"
@export var input_push : String = "input_push"
var sprites = {
	"right": Rect2(0, 0, 22, 22), 
	"left": Rect2(44, 0, 22, 22), 
	"up": Rect2(88, 0, 22, 22), 
	"down": Rect2(132, 0, 22, 22), 
	}

var last_direction: Vector2 = Vector2.RIGHT
var speed : float = 0.0
var weight_velocity : float = 0.0
var weight_angle : float = 0.0
var smooth_velocity : Vector2
var target_direction : Vector2
var is_in_air : bool = false

func _ready() -> void:
	#var sprite = get_node("Sprite2D")
	#sprite.region_enabled = true
	pass

func movement(delta):
	weight_velocity = 1 - exp(-smooth_speed * delta)
	weight_angle = 1 - exp(-smooth_speed_angle * delta)
	var input_direction := Input.get_vector(input_left, input_right, input_up, input_down).normalized()
	if input_direction != Vector2.ZERO:
		last_direction = input_direction
		print(last_direction)
	target_direction = Vector2.from_angle(lerp_angle(target_direction.angle(),last_direction.angle(),weight_angle))
	print(speed)
	print(target_direction)
	if Input.is_action_pressed("input_kick") and speed > 0:
		speed -= 1
		if speed < 0: speed = 0
	if Input.is_action_just_pressed("input_kick"):
		speed += (150-speed)
	speed = lerp(speed,0.0,weight_velocity)
	velocity = target_direction * speed
	move_and_slide()
	return target_direction
	
func select_sprite(dir):
	var sprite = get_node("Sprite2D")
	var angle = rad_to_deg(atan2(dir.y,dir.x))
	match [angle]:
		[var x] when x < 45 and  x >= -45:
			sprite.region_rect = sprites["right"]
		[var x] when x < -135 or x >= 135 :
			sprite.region_rect = sprites["left"]
		[var x] when x < -45 and  x >= -135 :
			sprite.region_rect = sprites["up"]
		[var x] when x < 135 and  x >= 45 :
			sprite.region_rect = sprites["down"]
		


func _physics_process(delta: float) -> void:
	var dir = movement(delta)
	select_sprite(dir) 
	
