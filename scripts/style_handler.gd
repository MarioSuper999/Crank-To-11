extends Node2D

#die meisten varibalen sind nd @export eif da man sie in editor nd ändern muss.
#ausser die combos, da falls man etwas tuffes beim playtesting macht, soll man ein combo addieren können

#all keys that can be picked for tricks
#possible_keys.pick_random() to pick them
var possible_keys = [KEY_U, KEY_I, KEY_O, KEY_P,
					KEY_G, KEY_H, KEY_J, KEY_L,
					KEY_V, KEY_B, KEY_N, KEY_M]


#IHR KÖNNT EURE EIGENE DINGE ADDIEREN. DA IST EIF ANFANG WEG PUSHEN
					 #normal combos. 3 in a row. These do 2x
@export var  normal_combos = [["rail","rail","rail"], ["ramp","ramp","ramp"], ["normal","normal","normal"]]
					  #super tricks. all 3 one after the other. These then do 3x
@export var super_combos = [["normal", "rail", "ramp"], ["normal", "ramp", "rail"], 
							["ramp", "normal", "rail"], ["ramp", "rail", "normal"], 
							["rail", "normal", "ramp"], ["rail", "ramp", "normal"]]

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


func UpdateCombos():
	if(super_combos in last_moves):
		multiplier = 3
	if(normal_combos in last_moves):
		multiplier = 2
	if(normal_combos not in last_moves && super_combos not in last_moves):
		multiplier = 1
		
	for move in last_moves:
		if(move == "rail"):
			cur_amount+=30
		if(move == "ramp"):
			cur_amount+=20
		else:
			cur_amount+=10
	
	Player_Score+=cur_amount
	#writes down the multiplier x cur_amount on screen above the score for 1 sec (pop up and down)
	
	#updates score on screen. go-up effekt wir in big_score handelt
	big_score.update_score(Player_Score)
	cur_amount = 0




#====DIE BRUCH ICH ND. SIND ABER IMMERNO DA, FALLS ÖPER SIE BRUCHT===
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Player_Score = 0
	big_score = $big_score
	big_score.update_score(Player_Score)
	little_score = $little_score
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
