extends Node2D
var quarterpipes = preload("res://prefabs/quarterpipe/quarterpipe_right.tscn")
signal player_entered_pipe_right

var positions_on_map = {
	"0": Vector2(5,5),
	"1": Vector2(5,25)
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
