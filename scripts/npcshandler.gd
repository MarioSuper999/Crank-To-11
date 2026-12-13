extends Node2D
@onready var player: CharacterBody2D = $"../Y-SORT/Player"
@onready var style_handler: Node2D = $"../Style_handler"



const NPC = preload("uid://ndsxlx0pdarr")
const crankscore := 20
var crankexpo := 1.0
@onready var playerscore : int = style_handler.Player_Score
@onready var lastscore = style_handler.Player_Score
		

func _ready() -> void:
	pass
	
func _process(_delta: float) -> void:
	if style_handler.Player_Score != lastscore:
		if style_handler.Player_Score > crankscore ** crankexpo:
				new_npc(randi_range(0,1))
				crankexpo += 0.25
				print("gr")
				lastscore = style_handler.Player_Score
	
func new_npc(eorf : int):
	var house_colliders = $"../Y-SORT/HouseCollision".get_children()
	var new_kid = NPC.instantiate()
	var houses : Dictionary
	var smallestf := 1000.0
	var smallestV : Vector2
	add_child(new_kid)
	new_kid.npctype = eorf
	#new_kid.global_position = $"../Y-SORT/HouseCollision".get_children()[randi_range(0,len($"../Y-SORT/HouseCollision".get_children()))].global_position
	for i in range(len($"../Y-SORT/HouseCollision".get_children())):
		houses[house_colliders[i].global_position] = (player.global_position.distance_to(house_colliders[i].global_position))
	for i in houses:
		if houses[i] < smallestf:
			smallestV = i
			smallestf = houses[i]
	smallestV[1] += 32
	new_kid.global_position = smallestV
