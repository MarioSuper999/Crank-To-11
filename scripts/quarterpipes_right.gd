extends Node2D
var quarterpipes = preload("res://prefabs/quarterpipe/quarterpipe_right.tscn")
signal player_entered_pipe_right

var positions_on_map = {
"0": Vector2(-222, -364),
"1": Vector2(-549, -142),
"2": Vector2(-787, -83),
"3": Vector2(-463, -93),
"4": Vector2(356, 41),
"5": Vector2(-172, -360),
"6": Vector2(155, -172),
"7": Vector2(174, 381),
"8": Vector2(-153, 530),
"9": Vector2(57, -456),
"10": Vector2(-225, 575),
"11": Vector2(-191, 396),
"12": Vector2(309, -88),
"13": Vector2(-143, 582),
"14": Vector2(-10, -488),
"15": Vector2(96, -345),
"16": Vector2(-107, -503),
"17": Vector2(-43, 469),
"18": Vector2(-660, 6),
"19": Vector2(139, -133),
"20": Vector2(327, -47),
"21": Vector2(48, -198),
"22": Vector2(-113, 313),
"23": Vector2(-673, -47),
"24": Vector2(302, 69),
"25": Vector2(-203, -430),
"26": Vector2(-232, -313),
"27": Vector2(-764, -250),
"28": Vector2(-135, 346),
"29": Vector2(-307, -197),
"30": Vector2(-655, 156),
"31": Vector2(336, 574),
"32": Vector2(-525, 287),
"33": Vector2(-461, 385),
"34": Vector2(262, 555),
"35": Vector2(-639, -72),
"36": Vector2(-197, 25),
"37": Vector2(-22, -448),
"38": Vector2(319, -12),
"39": Vector2(-633, 251),
"40": Vector2(-56, -309),
"41": Vector2(-247, 370),
"42": Vector2(-800, -460),
"43": Vector2(-285, -308),
"44": Vector2(-728, 298),
"45": Vector2(-652, 29),
"46": Vector2(-732, -289),
"47": Vector2(-212, 425),
"48": Vector2(-146, -475),
"49": Vector2(-360, 557),
"50": Vector2(387, 358),
"51": Vector2(-74, 553),
"52": Vector2(-366, 103),
"53": Vector2(-180, -455),
"54": Vector2(280, -204),
"55": Vector2(-696, -452),
"56": Vector2(86, -146),
"57": Vector2(-14, 248),
"58": Vector2(-294, -419),
"59": Vector2(-746, 327),
"60": Vector2(389, 518),
"61": Vector2(-517, 98),
"62": Vector2(-575, -499),
"63": Vector2(66, 475),
"64": Vector2(-585, 100),
"65": Vector2(-649, -466),
"66": Vector2(232, 6),
"67": Vector2(185, -410),
"68": Vector2(-815, 255),
"69": Vector2(-722, -499),
"70": Vector2(-745, -195),
"71": Vector2(379, -308),
"72": Vector2(61, 503),
"73": Vector2(-393, -404),
"74": Vector2(-131, -332),
"75": Vector2(-58, 335),
"76": Vector2(126, -91),
"77": Vector2(-672, 228),
"78": Vector2(-751, -462),
"79": Vector2(99, -426),
"80": Vector2(-459, -397),
"81": Vector2(-253, 535),
"82": Vector2(297, 513),
"83": Vector2(179, 447),
"84": Vector2(-97, -424),
"85": Vector2(-512, 472),
"86": Vector2(-710, 233),
"87": Vector2(-469, -328),
"88": Vector2(-238, 498),
"89": Vector2(-75, 364),
"90": Vector2(-345, 577),
"91": Vector2(-812, 297),
"92": Vector2(-568, 20),
"93": Vector2(-355, -90),
"94": Vector2(-325, -521),
"95": Vector2(-213, 518),
"96": Vector2(-670, -494),
"97": Vector2(-543, -527),
"98": Vector2(-419, -313),
"99": Vector2(220, 438)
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
		player_entered_pipe_right.emit()
		
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
