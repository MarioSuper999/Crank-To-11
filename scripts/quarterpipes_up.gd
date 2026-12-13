extends Node2D
var quarterpipes = preload("res://prefabs/quarterpipe/quarterpipe_up.tscn")

signal player_entered_pipe_up

var positions_on_map = {
	"0": Vector2(-578, -312),
"1": Vector2(-93, 134),
"2": Vector2(-727, -310),
"3": Vector2(-78, -332),
"4": Vector2(159, -111),
"5": Vector2(286, -392),
"6": Vector2(-580, 300),
"7": Vector2(-460, -201),
"8": Vector2(-228, 479),
"9": Vector2(-74, 294),
"10": Vector2(88, 245),
"11": Vector2(395, 253),
"12": Vector2(-802, -254),
"13": Vector2(154, -372),
"14": Vector2(-243, -518),
"15": Vector2(136, -423),
"16": Vector2(-807, -426),
"17": Vector2(-137, -392),
"18": Vector2(-425, -426),
"19": Vector2(-586, -135),
"20": Vector2(-708, 118),
"21": Vector2(315, -200),
"22": Vector2(-595, 77),
"23": Vector2(-206, 549),
"24": Vector2(-153, 140),
"25": Vector2(-281, -88),
"26": Vector2(66, 572),
"27": Vector2(265, -83),
"28": Vector2(79, -91),
"29": Vector2(-708, -420),
"30": Vector2(174, -133),
"31": Vector2(-424, 24),
"32": Vector2(-97, 471),
"33": Vector2(-241, -428),
"34": Vector2(-738, -91),
"35": Vector2(-101, 513),
"36": Vector2(342, -317),
"37": Vector2(-55, -469),
"38": Vector2(-781, -4),
"39": Vector2(173, 477),
"40": Vector2(64, 548),
"41": Vector2(-18, 561),
"42": Vector2(328, 128),
"43": Vector2(-162, -435),
"44": Vector2(-605, -11),
"45": Vector2(-414, 450),
"46": Vector2(86, -371),
"47": Vector2(-640, -92),
"48": Vector2(-695, 158),
"49": Vector2(391, 475),
"50": Vector2(225, -85),
"51": Vector2(-178, -410),
"52": Vector2(-674, 579),
"53": Vector2(-633, -502),
"54": Vector2(-298, 470),
"55": Vector2(-288, -512),
"56": Vector2(-521, 582),
"57": Vector2(74, 138),
"58": Vector2(95, 370),
"59": Vector2(-474, 25),
"60": Vector2(6, 496),
"61": Vector2(304, 48),
"62": Vector2(18, 578),
"63": Vector2(-51, -418),
"64": Vector2(-166, -201),
"65": Vector2(-572, 579),
"66": Vector2(-585, 249),
"67": Vector2(-715, -47),
"68": Vector2(-769, 281),
"69": Vector2(295, -422),
"70": Vector2(-435, 579),
"71": Vector2(-497, -501),
"72": Vector2(-326, 135),
"73": Vector2(-720, 260),
"74": Vector2(219, 134),
"75": Vector2(-814, -309),
"76": Vector2(-63, 21),
"77": Vector2(-705, -478),
"78": Vector2(-37, 360),
"79": Vector2(-253, -197),
"80": Vector2(-244, 139),
"81": Vector2(26, 359),
"82": Vector2(-352, 253),
"83": Vector2(-39, -200),
"84": Vector2(303, 537),
"85": Vector2(-473, -309),
"86": Vector2(-56, 257),
"87": Vector2(178, -193),
"88": Vector2(-583, 467),
"89": Vector2(-131, -308),
"90": Vector2(-748, 28),
"91": Vector2(-706, 28),
"92": Vector2(-8, -507),
"93": Vector2(280, -337),
"94": Vector2(-220, -475),
"95": Vector2(389, 138),
"96": Vector2(304, -315),
"97": Vector2(-704, 200),
"98": Vector2(-159, 444),
"99": Vector2(319, 16)
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	place_pipes()
	pass # Replace with function body.

func place_pipes():
	for i in range(positions_on_map.size()):
		var new_pipe = quarterpipes.instantiate()
		add_child(new_pipe)
		new_pipe.position = positions_on_map[str(i)]
		new_pipe.get_node("Sprite2D/Area2D").body_entered.connect(send_signal_player_entered_pipe)
		
func send_signal_player_entered_pipe(type):
	if type == $"../Player":
		print("enter pipe")
		player_entered_pipe_up.emit()
		
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
