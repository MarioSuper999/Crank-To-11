extends CharacterBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var camera: Camera2D = $Camera2D
@onready var style_handler: Node2D = $"../../Style_handler"
@onready var trick_ui: Node2D = $"../../Trick_UI"

@export var can_move : bool = true
@export var qp_radius : float = 10

@export var in_air : bool = false #for when in air. sent when kickflip done
@export var on_rails : bool = false #Timo, addiere eif set to true, wenn auf rails

@export_group("Speeds")
@export var max_speed : float = 150
@export var smooth_speed := 0.1
@export var smooth_speed_angle := 20
@export var jump_velocity : float = 3

@export_group("Input Actions")
#basic. wasd
@export var input_left : String = "input_left"
@export var input_right : String = "input_right"
@export var input_up : String = "input_up"
@export var input_down : String = "input_down"
@export var input_push : String = "input_push"
@export var input_kick : String = "input_kick" #K


var last_direction: Vector2 = Vector2.RIGHT
var speed : float = 0.0
var weight_velocity : float = 0.0
var weight_angle : float = 0.0
var smooth_velocity : Vector2
var target_direction : Vector2
var last_in_air : bool = false
var is_in_air : bool = false
var in_trick := false
var input_direction : Vector2 = Vector2.RIGHT

#quarterpipe variables
var onramp_speed : float = 0.0
var onramp_angle : float = 0.0
var th_lipy : Vector2

#quarterpipe signal bools
var onramp : int = 0
var qp_right_signal : bool = false
var qp_left_signal : bool = false
var qp_up_signal : bool = false
var qp_down_signal : bool = false
var air_height : float = 0.0

#damit wir den style_handler benutzen können

func movement(delta):
	if not in_trick:
		weight_velocity = 1 - exp(-smooth_speed * delta)
		weight_angle = 1 - exp(-smooth_speed_angle * delta)
		input_direction = Input.get_vector(input_left, input_right, input_up, input_down).normalized()
		if input_direction.x != 0 and input_direction.y != 0:
			input_direction.y = 0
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
			speed += (max_speed - speed)/2
		speed = lerp(speed,0.0,weight_velocity)
		speed -= 0.01
		if speed < 1: speed = 0
		velocity = target_direction * speed
		
	return target_direction

func kickflip(angle):
	var sprite = get_node("AnimatedSprite2D")
	if Input.is_action_pressed("kickflip") and speed > 0 and not in_trick:
		in_trick = true
		#BITTE ADDIEREN: check if in air. if on ramp but not in air then failed trick.
		
		#goes to the trick_UI. Player needs to do the trick for animation to be called
		#if succesfull trick, then it does kickflip. the else is pass bc later will be failed trick
		#the count is held in the trick_ui, where effects are also done
		if(await trick_ui.trick_welldone()):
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
			$Effects.visible = true
			$Effects.play("normal trick")
			await $Effects.animation_finished
			$Effects.stop()
			$Effects.visible = false
			#if on rails or in air then sends info
			#calls the kickflip trick func in style script. (style script handles effects & UI)
			style_handler.UpdateMoves(in_air, on_rails)
		
		else:#failed trick
			in_trick = false
			$Effects.visible = true
			$Effects.play("failed")
			await $Effects.animation_finished
			$Effects.stop()
			$Effects.visible = false
		
		


func no_kickflip():
	var sprite = get_node("AnimatedSprite2D")
	in_trick = false
	sprite.offset = Vector2(0,0)

func select_sprite(dir):
	if not in_trick:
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

func _ready() -> void:
	get_node("AnimatedSprite2D").animation_finished.connect(no_kickflip)
	$"../quarterpipes_right".player_entered_pipe_right.connect(qp_right)
	$"../quarterpipes_left".player_entered_pipe_left.connect(qp_left)
	$"../quarterpipes_up".player_entered_pipe_up.connect(qp_up)
	$"../quarterpipes_down".player_entered_pipe_down.connect(qp_down)

func _physics_process(delta: float) -> void:
	if onramp == 0 or in_air == true:
		var dir = movement(delta)
		var angle = select_sprite(dir) 
		kickflip(angle)
	quarterpipe_left(delta)
	quarterpipe_right(delta)
	quarterpipe_up(delta)
	quarterpipe_down(delta)
	move_and_slide()

func _process(_delta: float) -> void:
	if last_in_air == true and last_in_air != in_air:
		camera.screenshake(0.4)
	last_in_air = in_air

	if onramp:
		if onramp != 3:
			z_as_relative = false
			z_index = 100
		elif in_air:
			z_as_relative = false
			z_index = 100
	else: 
		z_as_relative = true
		z_index = 0

#===========QUARTERPIPES===============

func set_on_top(enabled: bool) -> void:
	z_as_relative = not enabled
	z_index = 100 if enabled else 0

func quarterpipe_left(delta):
	if onramp == 0 and qp_left_signal:
		onramp = -1
		qp_left_signal = false
		onramp_angle = 0.0
		onramp_speed = -velocity.x
		th_lipy = Vector2(global_position.x - qp_radius, global_position.y - qp_radius)
	if onramp == -1:
		var collison_node = get_node("CollisionShape2D")
		collison_node.disabled = true
		onramp_speed -= get_gravity().y/5 * sin(onramp_angle) * delta
		if onramp_angle >= PI / 2:
			in_air = true
			$AnimatedSprite2D.offset = Vector2(0,-10)
			$AnimatedSprite2D.play("qp_left")
			onramp_angle = PI / 2.0
			velocity = Vector2(0.0, -onramp_speed)
			air_height = th_lipy.y - global_position.y
			if onramp_speed < 0 and air_height <= 1.0: #if just in air
				onramp_angle = (PI / 2.0) + (air_height / qp_radius)
				air_height = 0.0
		else:
			in_air = false
			$AnimatedSprite2D.offset = Vector2(0,0)
			var angular_speed = onramp_speed / qp_radius
			onramp_angle = min(onramp_angle + angular_speed * delta, PI / 2.0)
		velocity = Vector2(-cos(onramp_angle), -sin(onramp_angle)) * onramp_speed
		if onramp_angle <= 0.0 and onramp_speed < 0.0:
			onramp = 0
			velocity = Vector2(-onramp_speed, 0.0)
			last_direction = Vector2.RIGHT
			target_direction = Vector2.RIGHT
			collison_node.disabled = false

func quarterpipe_right(delta):
	if onramp == 0 and qp_right_signal:
		onramp = 1
		qp_right_signal = false
		onramp_angle = 0.0
		onramp_speed = velocity.x
		th_lipy = Vector2(global_position.x + qp_radius, global_position.y - qp_radius)
	if onramp == 1:
		var collison_node = get_node("CollisionShape2D")
		collison_node.disabled = true
		onramp_speed -= get_gravity().y/5 * sin(onramp_angle) * delta
		if onramp_angle >= PI / 2:
			in_air = true
			$AnimatedSprite2D.offset = Vector2(0,-10)
			$AnimatedSprite2D.play("qp_right")
			onramp_angle = PI / 2.0
			velocity = Vector2(0.0, -onramp_speed)
			air_height = th_lipy.y - global_position.y
			if onramp_speed < 0 and air_height <= 1.0: #if just in air
				onramp_angle = (PI / 2.0) + (air_height / qp_radius)
				air_height = 0.0
		else:
			in_air = false
			$AnimatedSprite2D.offset = Vector2(0,0)
			var angular_speed = onramp_speed / qp_radius
			onramp_angle = min(onramp_angle + angular_speed * delta, PI / 2.0)
		velocity = Vector2.from_angle(-onramp_angle) * onramp_speed
		if onramp_angle <= 0.0 and onramp_speed < 0.0:
			onramp = 0
			velocity = Vector2(onramp_speed, 0.0)
			last_direction = Vector2.LEFT
			target_direction = Vector2.LEFT
			collison_node.disabled = false

func quarterpipe_up(delta):
	if onramp == 0 and qp_up_signal:
		onramp = 2
		qp_up_signal = false
		onramp_angle = 0.0
		onramp_speed = -velocity.y
		th_lipy = Vector2(global_position.x, global_position.y - qp_radius)
	if onramp == 2:
		var collison_node = get_node("CollisionShape2D")
		collison_node.disabled = true
		onramp_speed -= get_gravity().y/5 * sin(onramp_angle) * delta
		if onramp_angle >= PI / 2:
			in_air = true
			$AnimatedSprite2D.offset = Vector2(0,-10)
			$AnimatedSprite2D.play("qp_up")
			onramp_angle = PI / 2.0
			velocity = Vector2(0.0, -onramp_speed)
			air_height = th_lipy.y - global_position.y
			if onramp_speed < 0 and air_height <= 0.0:
				in_air = true
				onramp_angle = (PI / 2.0) + (air_height / qp_radius)
				air_height = 0.0
		else:
			in_air = false
			$AnimatedSprite2D.offset = Vector2(0,0)
			var angular_speed = onramp_speed / qp_radius
			onramp_angle = min(onramp_angle + angular_speed * delta, PI / 2.0)
		velocity = Vector2(0.0,-onramp_speed)
		if onramp_angle <= 0.0 and onramp_speed < 0.0:
			onramp = 0
			velocity = Vector2(0.0, -onramp_speed)
			last_direction = Vector2.DOWN
			target_direction = Vector2.DOWN
			collison_node.disabled = false

func quarterpipe_down(delta):
	if onramp == 0 and qp_down_signal:
		onramp = 3
		qp_down_signal = false
		onramp_angle = 0.0
		onramp_speed = velocity.y
		th_lipy = Vector2(global_position.x, global_position.y)
	if onramp == 3:
		var collison_node = get_node("CollisionShape2D")
		collison_node.disabled = true
		onramp_speed -= get_gravity().y/5 * sin(onramp_angle) * delta
		if onramp_angle >= PI / 2:
			in_air = true
			$AnimatedSprite2D.offset = Vector2(0,-10)
			$AnimatedSprite2D.play("qp_down")
			onramp_angle = PI / 2.0
			velocity = Vector2(0.0, -onramp_speed)
			air_height = th_lipy.y - global_position.y
			if onramp_speed < 0 and air_height <= 0.0:
				in_air = true
				onramp_angle = (PI / 2.0) + (air_height / qp_radius)
				air_height = 0.0
		else:
			in_air = false
			$AnimatedSprite2D.offset = Vector2(0,0)
			var angular_speed = onramp_speed / qp_radius
			onramp_angle = min(onramp_angle + angular_speed * delta, PI / 2.0)
		velocity = Vector2(0.0, onramp_speed * (cos(onramp_angle)-sin(onramp_angle)))
		if onramp_angle <= 0.0 and onramp_speed < 0.0:
			onramp = 0
			velocity = Vector2(0.0, onramp_speed)
			last_direction = Vector2.UP
			target_direction = Vector2.UP
			collison_node.disabled = false

func qp_right(): #funktion fuer rechte quarterpipe
	qp_right_signal = true
func qp_left(): #funktion fuer linke quarterpipe
	qp_left_signal = true
func qp_up(): #funktion fuer obere quarterpipe
	qp_up_signal = true
func qp_down(): #funktion fuer obere quarterpipe
	qp_down_signal = true
