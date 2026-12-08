extends CharacterBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@export var can_move : bool = true
@export_group("Speeds")
@export var base_speed : float = 7.0
@export var smooth_speed := 0.1
@export var jump_velocity : float = 3
@export_group("Input Actions")
@export var input_left : String = "input_left"
@export var input_right : String = "input_right"
@export var input_up : String = "input_up"
@export var input_down : String = "input_down"
@export var input_push : String = "input_push"

var last_direction: Vector2 = Vector2.RIGHT
var speed : float = 0.0
var weight_velocity : float = 0.0
var weight_angle : float = 0.0
var smooth_velocity : Vector2
var direction_lerp : Vector2
var is_in_air : bool = false

func _physics_process(delta: float) -> void:
	weight_velocity = 1 - exp(-smooth_speed * delta)
	weight_angle = 1 - exp(-smooth_speed/20 * delta)
	var direction := Input.get_vector(input_left, input_right, input_up, input_down)
	if direction != Vector2.ZERO:
		direction_lerp = direction.normalized()
	var new_direction = lerp_angle(direction.angle(),direction_lerp.angle(),weight_angle)
	if Input.is_action_just_pressed("input_kick"):
		speed += 50
	
	speed = lerp(speed,0.0,weight_velocity)
	print(velocity,new_direction,speed)
	velocity = new_direction * speed
	move_and_slide()
