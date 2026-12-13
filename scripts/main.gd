extends Node2D
@onready var player: CharacterBody2D = $"Y-SORT/Player"
#@onready var npc: CharacterBody2D = $NPC
@export var navigation_region_2d: NavigationRegion2D

func _process(_delta: float) -> void:
	#if is_instance_valid(npc) and npc.is_inside_tree():
		#npc.getplayerposition(player.global_position)
	pass

func _ready() -> void:
	get_tree().current_scene.ready.connect(_on_scenetree_ready)
	
func _on_scenetree_ready():
	navigation_region_2d.bake_navigation_polygon(true)
	print("bakedbaked")
	
