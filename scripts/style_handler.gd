extends Node2D

#die meisten varibalen sind nd @export eif da man sie in editor nd ändern muss.
#ausser die combos, da falls man etwas tuffes beim playtesting macht, soll man ein combo addieren können




#IHR KÖNNT EURE EIGENE DINGE ADDIEREN. DA IST EIF ANFANG WEG PUSHEN
					 #normal combos. 3 in a row. These do 2x
@export var  normal_combos = [["rail","rail","rail"], ["ramp","ramp","ramp"], ["normal","normal","normal"]]
					  #super tricks. all 3 one after the other. These then do 3x
@export var super_combos = [["normal", "rail", "ramp"], ["normal", "ramp", "rail"], 
							["ramp", "normal", "rail"], ["ramp", "rail", "normal"], 
							["rail", "normal", "ramp"], ["rail", "ramp", "normal"]]
@onready var player: CharacterBody2D = $"../Y-SORT/Player"

#weil man nicht mit etwas anfängt
var Player_Score

#wir benutzen eif normalen array, da es nur maximal 3 sein wird.
#falls wir dann es zu einem grösseren Spiel machen, würde ich es zu einem deque ändern
var last_moves = [] 
var multiplier : int = 1 #eifacher so anstatt es so als string bro ka

#wird in UpdateCombos benutzt
var cur_amount : int


#big_score sind gelbe. little_score ist mit multipliers
var big_score
var little_score

func UpdateMoves(in_air, on_rails):
	if(in_air && !on_rails):
		last_moves.append("rail")
	elif(!in_air&&on_rails):
		last_moves.append("ramp")
	else:
		last_moves.append("normal")

	if(len(last_moves)==3): #falls einen Combo jz möglich ist
		UpdateCombos()
		last_moves = []


func UpdateCombos():  #ADD THE EFFECTS FOR SUPER TRICK ETC. FROM EFFECTS SPRITESHEET
	if(last_moves in super_combos):
		multiplier = 3
	if(last_moves in normal_combos):
		multiplier = 2
	if(last_moves not in normal_combos && last_moves not in super_combos):
		multiplier = 1
		
	for move in last_moves:
		if(move == "rail"):
			cur_amount+=7
		if(move == "ramp"):
			cur_amount+=5
		else:
			cur_amount+=3
	
	Player_Score+=multiplier*cur_amount
	#writes down the multiplier x cur_amount on screen above the score for 1 sec (pop up and down)
	little_score.update_score(multiplier, cur_amount)
	#updates score on screen. go-up effekt wir in big_score handelt
	big_score.update_score(Player_Score)
	cur_amount = 0

func _process(_delta: float) -> void:
	global_position = player.global_position

func _ready() -> void:
	Player_Score = 0
	big_score = $big_score
	big_score.update_score(Player_Score)
	little_score = $little_score
