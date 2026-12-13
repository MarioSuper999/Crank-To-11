extends AudioStreamPlayer

var drums = {
	"1": preload("res://music/kaveo_split/easy_drums.wav"),
	"2": preload("res://music/kaveo_split/medium_drums.wav"),
	"3": preload("res://music/kaveo_split/hard_drums.wav"),
	"4": preload("res://music/kaveo_split/mega_drums.wav"),
 	}
var basses = {
	"1": preload("res://music/kaveo_split/easy_bass.wav"),
	"2": preload("res://music/kaveo_split/easy_bass.wav"),
	"3": preload("res://music/kaveo_split/hard_bass.wav"),
	"4": preload("res://music/kaveo_split/hard_bass.wav"),
 	}
var guitars = {
	"1": null,
	"2": null,
	"3": preload("res://music/kaveo_split/easy_guitar.wav"),
	"4": preload("res://music/kaveo_split/hard_guitar.wav"),
 	}

var instruments = {
	"1": drums,
	"2": basses,
	"3": guitars
}

var intensity := 2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	finished.connect(play_music)
	play_music()

func get_progression(x):
	return instruments[str(intensity)][str(x)]

func play_music():
	var progression = get_progression(randi_range(1, 2))
	stream = progression
	play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
