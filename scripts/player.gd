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

var last_direction: Vector2 = Vector2.RIGHT
var speed : float = 0.0
var weight_velocity : float = 0.0
var weight_angle : float = 0.0
var smooth_velocity : Vector2
var target_direction : Vector2
var is_in_air : bool = false
var in_kickflip := false

func _ready() -> void:
	get_node("AnimatedSprite2D").animation_finished.connect(no_kickflip)
	pass

func movement(delta):
	if not in_kickflip:
		weight_velocity = 1 - exp(-smooth_speed * delta)
		weight_angle = 1 - exp(-smooth_speed_angle * delta)
		var input_direction := Input.get_vector(input_left, input_right, input_up, input_down).normalized()
		if input_direction != Vector2.ZERO:
			last_direction = input_direction
			#print(last_direction)
		target_direction = Vector2.from_angle(lerp_angle(target_direction.angle(),last_direction.angle(),weight_angle))
		#print(speed)
		#print(target_direction)
		if Input.is_action_pressed("input_kick") and speed > 0:
			speed -= 1
			if speed < 0: speed = 0
		if Input.is_action_just_pressed("input_kick"):
			speed += (150-speed)
		speed = lerp(speed,0.0,weight_velocity)
		velocity = target_direction * speed
	move_and_slide()
	return target_direction

func kickflip(angle):
	var sprite = get_node("AnimatedSprite2D")
	if Input.is_action_pressed("kickflip") and speed > 0 and not in_kickflip:
		in_kickflip = true 
		match [angle]:
			[var x] when x < 45 and  x >= -45:
				sprite.offset = Vector2(0,-10)
				sprite.play("kickflip_right")
			[var x] when x < -135 or x >= 135 :
				sprite.offset = Vector2(0,-10)
				sprite.play("kickflip_left")
			[var x] when x < -45 and  x >= -135 :
				sprite.offset = Vector2(0,-10)
				sprite.play("kickflip_up")
			[var x] when x < 135 and  x >= 45 :
				sprite.offset = Vector2(0,-10)
				sprite.play("kickflip_down")

func no_kickflip():
	var sprite = get_node("AnimatedSprite2D")
	in_kickflip = false
	sprite.offset = Vector2(0,0)

func select_sprite(dir):
	if not in_kickflip:
		var sprite = get_node("AnimatedSprite2D")
		var angle = rad_to_deg(atan2(dir.y,dir.x))
		match [angle]:
			[var x] when x < 45 and  x >= -45:
				sprite.play("idle_right")
			[var x] when x < -135 or x >= 135 :
				sprite.play("idle_left")
			[var x] when x < -45 and  x >= -135 :
				sprite.play("idle_up")
			[var x] when x < 135 and  x >= 45 :
				sprite.play("idle_down")
		return angle
	return 1


func _physics_process(delta: float) -> void:
	var dir = movement(delta)
	var angle = select_sprite(dir) 
	kickflip(angle)
	

	
