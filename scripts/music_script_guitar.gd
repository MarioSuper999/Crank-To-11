extends AudioStreamPlayer
@onready var style_handler: Node2D = $"../Style_handler"
@onready var player_score  = style_handler.Player_Score
var music_playing : bool = false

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

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	finished.connect(play_music)

func get_progression(x):
	return instruments["3"][str(x)]

func play_music():
	var score = 1
	if player_score > 500:
		score = 4
	elif player_score > 300:
		score = 3
	elif player_score > 150:
		score = 2
	var progression = get_progression(score)
	stream = progression
	play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if player_score == null:
		player_score = style_handler.Player_Score
	if player_score != null and not music_playing:
		print("zylan fick dich niemerd het dich gern nummene chlini männer hend dich gern so wie du chlini manne liebsch")
		music_playing = true
		play_music()
