extends AudioStreamPlayer

var chillprogs = {
	"1": preload("res://music/oldmusic/chillprog1.mp3"),
	"2": preload("res://music/oldmusic/chillprog2.mp3"),
	"3": preload("res://music/oldmusic/chillprog3.mp3"),
	"4": preload("res://music/oldmusic/chillprog4.mp3"),
	"5": preload("res://music/oldmusic/chillprog5.mp3"),
 	}
var mediumprogs = {
	"1": preload("res://music/oldmusic/mediumprog1.mp3"),
	"2": preload("res://music/oldmusic/mediumprog2.mp3"),
	"3": preload("res://music/oldmusic/mediumprog3.mp3"),
	"4": preload("res://music/oldmusic/mediumprog4.mp3"),
	"5": preload("res://music/oldmusic/mediumprog5.mp3"),
 	}
var progressions = {
	"1": chillprogs,
	"2": mediumprogs
}
var intensity := 2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	finished.connect(play_music)
	play_music()
	pass # Replace with function body.

func get_progression(x):
	return progressions[str(intensity)][str(x)]

func play_music():
	var progression = get_progression(randi_range(1, 5))
	stream = progression
	play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
