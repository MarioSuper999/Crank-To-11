extends Node2D
@onready var player: CharacterBody2D = $Player
@onready var npc: CharacterBody2D = $NPC

func _process(_delta: float) -> void:
	if is_instance_valid(npc) and npc.is_inside_tree():
		npc.getplayerposition(player.global_position)
