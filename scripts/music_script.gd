extends AudioStreamPlayer

var progression = {
	"1": preload("res://placeholders/music/progression1.mp3"),
	"2": preload("res://placeholders/music/progression2.mp3"),
	"3": preload("res://placeholders/music/progression3.mp3"),
 	}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	finished.connect(play_music)
	play_music()
	pass # Replace with function body.

func get_progression(x):
	return progression[str(x)]

func play_music():
	var new_progression = get_progression(randi_range(1, progression.size()))
	stream = new_progression
	play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
