extends CharacterBody2D

var anger : float = 0.0
var anger_threshold : float = 67.69
var playerposition : Vector2

func _physics_process(_delta: float) -> void:
	if anger >= anger_threshold:
		angrybehavior(_delta)
	else: 
		peacefulbehavior()

func angrybehavior(delta) -> void:
	look_at(playerposition)
	
	

func peacefulbehavior() -> void:
	pass

func getplayerposition(main_playerposition):
	playerposition = main_playerposition
