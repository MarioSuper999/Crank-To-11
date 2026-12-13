extends Node2D
var quarterpipes = preload("res://prefabs/quarterpipe/quarterpipe_left.tscn")

signal player_entered_pipe_left

var positions_on_map = {
"0": Vector2(-320, 105),
"1": Vector2(-451, 462),
"2": Vector2(-67, -356),
"3": Vector2(-745, -422),
"4": Vector2(-663, 135),
"5": Vector2(18, -85),
"6": Vector2(53, -310),
"7": Vector2(-353, -470),
"8": Vector2(277, 251),
"9": Vector2(353, -88),
"10": Vector2(-121, -360),
"11": Vector2(-405, -349),
"12": Vector2(-415, 248),
"13": Vector2(263, -310),
"14": Vector2(281, 13),
"15": Vector2(-34, -11),
"16": Vector2(-27, -61),
"17": Vector2(247, -376),
"18": Vector2(207, -378),
"19": Vector2(-665, 189),
"20": Vector2(-576, -106),
"21": Vector2(-413, 425),
"22": Vector2(273, 131),
"23": Vector2(-47, -517),
"24": Vector2(-783, -290),
"25": Vector2(-210, 361),
"26": Vector2(-363, -426),
"27": Vector2(-42, 507),
"28": Vector2(119, -111),
"29": Vector2(100, -324),
"30": Vector2(-51, -83),
"31": Vector2(-98, -456),
"32": Vector2(103, -390),
"33": Vector2(-797, 354),
"34": Vector2(210, 406),
"35": Vector2(-635, -522),
"36": Vector2(388, -61),
"37": Vector2(-668, -424),
"38": Vector2(113, 408),
"39": Vector2(-191, 138),
"40": Vector2(-245, -454),
"41": Vector2(-233, -495),
"42": Vector2(-369, 29),
"43": Vector2(-341, 474),
"44": Vector2(183, 131),
"45": Vector2(-160, 29),
"46": Vector2(-233, 453),
"47": Vector2(-507, -192),
"48": Vector2(210, 490),
"49": Vector2(-83, 490),
"50": Vector2(130, 365),
"51": Vector2(-783, -507),
"52": Vector2(363, 11),
"53": Vector2(-702, 53),
"54": Vector2(190, 357),
"55": Vector2(380, -201),
"56": Vector2(392, 65),
"57": Vector2(-798, -204),
"58": Vector2(-641, 357),
"59": Vector2(-85, -383),
"60": Vector2(-480, -533),
"61": Vector2(-26, 582),
"62": Vector2(-466, 439),
"63": Vector2(-320, 549),
"64": Vector2(-556, 71),
"65": Vector2(-679, -314),
"66": Vector2(361, 498),
"67": Vector2(-533, -498),
"68": Vector2(-465, 141),
"69": Vector2(245, 28),
"70": Vector2(195, 577),
"71": Vector2(-378, 477),
"72": Vector2(288, 469),
"73": Vector2(-134, 558),
"74": Vector2(-511, 135),
"75": Vector2(-471, 415),
"76": Vector2(-106, 584),
"77": Vector2(298, 567),
"78": Vector2(-400, -380),
"79": Vector2(-753, -55),
"80": Vector2(-613, 22),
"81": Vector2(195, 519),
"82": Vector2(213, 469),
"83": Vector2(291, 356),
"84": Vector2(-339, 81),
"85": Vector2(-553, 140),
"86": Vector2(-809, 467),
"87": Vector2(228, 381),
"88": Vector2(-679, 365),
"89": Vector2(-776, 259),
"90": Vector2(-409, -90),
"91": Vector2(245, 584),
"92": Vector2(-715, -19),
"93": Vector2(-798, -529),
"94": Vector2(-280, 101),
"95": Vector2(-186, -527),
"96": Vector2(-524, -101),
"97": Vector2(-589, -479),
"98": Vector2(239, -25),
"99": Vector2(-789, 325)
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
		player_entered_pipe_left.emit()
		
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
