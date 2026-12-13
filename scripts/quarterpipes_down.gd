extends Node2D
var quarterpipes = preload("res://prefabs/quarterpipe/quarterpipe_down.tscn")

signal player_entered_pipe_down

var positions_on_map = {
"0": Vector2(-553, -457),
"1": Vector2(215, -314),
"2": Vector2(-653, -20),
"3": Vector2(-687, -90),
"4": Vector2(-789, 18),
"5": Vector2(-113, 536),
"6": Vector2(109, -169),
"7": Vector2(-285, 135),
"8": Vector2(34, -535),
"9": Vector2(-740, 354),
"10": Vector2(-257, -399),
"11": Vector2(-403, 136),
"12": Vector2(-293, 248),
"13": Vector2(-284, -486),
"14": Vector2(-601, 44),
"15": Vector2(-275, 500),
"16": Vector2(-639, 112),
"17": Vector2(244, 520),
"18": Vector2(-133, -534),
"19": Vector2(58, -493),
"20": Vector2(378, 110),
"21": Vector2(-517, 340),
"22": Vector2(273, 425),
"23": Vector2(110, -197),
"24": Vector2(-540, 249),
"25": Vector2(-712, -526),
"26": Vector2(170, -334),
"27": Vector2(244, -411),
"28": Vector2(-576, 330),
"29": Vector2(-152, 499),
"30": Vector2(-467, -360),
"31": Vector2(-737, -218),
"32": Vector2(-181, -320),
"33": Vector2(107, 445),
"34": Vector2(-165, 248),
"35": Vector2(354, 84),
"36": Vector2(-383, 388),
"37": Vector2(-44, 135),
"38": Vector2(-617, 223),
"39": Vector2(-506, -166),
"40": Vector2(-641, 72),
"41": Vector2(-292, 76),
"42": Vector2(-207, -388),
"43": Vector2(329, 359),
"44": Vector2(-195, -500),
"45": Vector2(4, 535),
"46": Vector2(-346, 508),
"47": Vector2(224, -344),
"48": Vector2(-364, -199),
"49": Vector2(-432, 359),
"50": Vector2(-162, 475),
"51": Vector2(287, -367),
"52": Vector2(-348, 359),
"53": Vector2(203, 247),
"54": Vector2(-676, -198),
"55": Vector2(-499, -466),
"56": Vector2(-724, 470),
"57": Vector2(-10, -532),
"58": Vector2(-633, -202),
"59": Vector2(-112, -87),
"60": Vector2(-258, -341),
"61": Vector2(-278, 559),
"62": Vector2(-699, 83),
"63": Vector2(-110, 25),
"64": Vector2(-474, 363),
"65": Vector2(-549, -432),
"66": Vector2(-344, -499),
"67": Vector2(-612, -440),
"68": Vector2(-808, -42),
"69": Vector2(-496, 253),
"70": Vector2(-558, -195),
"71": Vector2(-530, -313),
"72": Vector2(-495, -426),
"73": Vector2(393, 581),
"74": Vector2(-581, 273),
"75": Vector2(-723, -256),
"76": Vector2(-617, 139),
"77": Vector2(-124, 283),
"78": Vector2(344, 524),
"79": Vector2(-621, 195),
"80": Vector2(-514, 27),
"81": Vector2(312, 102),
"82": Vector2(217, -52),
"83": Vector2(385, -24),
"84": Vector2(170, 423),
"85": Vector2(-563, 361),
"86": Vector2(-742, 4),
"87": Vector2(-183, -90),
"88": Vector2(-415, -535),
"89": Vector2(-579, -170),
"90": Vector2(206, -534),
"91": Vector2(3, -312),
"92": Vector2(-788, 138),
"93": Vector2(290, 387),
"94": Vector2(-323, 34),
"95": Vector2(257, -59),
"96": Vector2(-522, 316),
"97": Vector2(-340, -310),
"98": Vector2(16, -431),
"99": Vector2(327, -534)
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
		player_entered_pipe_down.emit()
		
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
