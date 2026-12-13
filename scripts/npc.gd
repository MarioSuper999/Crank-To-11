extends CharacterBody2D


@onready var player: CharacterBody2D = $"../../Y-SORT/Player"
@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D
@onready var npc: CharacterBody2D = $"."
@onready var sprite_2d: Sprite2D = $Sprite2D



var anger : float = 0.0
var anger_threshold : float = 67.69
var playerposition : Vector2
var direction: Vector2
@onready var npctype : int

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	navigation_agent_2d.target_position = player.global_position
	direction = global_position.direction_to(navigation_agent_2d.get_next_path_position())
	#(-x,0) = left
	#(x,0) = right
	#(0,-x) = up
	#(0,x) = down
	if abs(direction[0]) > abs(direction[1]) and direction[0] < 0:
		sprite_2d.region_rect = Rect2(48 if npctype in [0,2] else 112,0 if npctype in [0,1] else 16,16,16)
	elif abs(direction[0]) > abs(direction[1]) and direction[0] > 0:
		sprite_2d.region_rect = Rect2(32 if npctype in [0,2] else 96,0 if npctype in [0,1] else 16,16,16)
	elif abs(direction[0]) < abs(direction[1]) and direction[1] < 0:
		sprite_2d.region_rect = Rect2(16 if npctype in [0,2] else 80,0 if npctype in [0,1] else 16,16,16)
	elif abs(direction[0]) < abs(direction[1]) and direction[1] > 0:
		sprite_2d.region_rect = Rect2(0 if npctype in [0,2] else 64,0 if npctype in [0,1] else 16,16,16)
	
	if navigation_agent_2d.is_target_reached() == false:
		velocity = velocity.lerp(direction * 50, delta)
		move_and_slide()
	
	#if anger >= anger_threshold:
		#angrybehavior(delta)
	#else: 
		#peacefulbehavior()

#func angrybehavior(delta) -> void:
	#look_at(playerposition)
	#
	

func peacefulbehavior() -> void:
	pass

func getplayerposition(main_playerposition):
	playerposition = main_playerposition
