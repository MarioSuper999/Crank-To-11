extends Node2D

signal trick_input_finished(success)

@onready var Trick_Count : int = 0
var succesful : bool

@export var effect_sheet: Texture2D

#all keys that can be picked for tricks
var possible_keys = [KEY_U, KEY_I, KEY_O, KEY_P,
					KEY_G, KEY_H, KEY_J, KEY_L,
					KEY_V, KEY_B, KEY_N, KEY_M]

@onready var boombox = $Boombox
@onready var dial_1 = $dial_1
@onready var dial_2 = $dial_2
@onready var dial_3 = $dial_3
@onready var TextBoxes = $button_text
@onready var player: CharacterBody2D = $"../Y-SORT/Player"

@onready var dial_1_pos = $dial_1.position
@onready var dial_2_pos = $dial_2.position
@onready var dial_3_pos = $dial_3.position

var trick_keys = []
var cur_key = 0
var input_active = false
var input_locked = false


func trick_welldone():
	Trick_Count += 1
	var amount = Trick_Count

	boombox.visible = true

	dial_1.visible = false
	dial_2.visible = false
	dial_3.visible = false

	TextBoxes.visible = true
	
	trick_keys = []

	for i in range(amount):
		trick_keys.append(possible_keys.pick_random())

	var text = ""

	for i in range(len(trick_keys)):
		text += OS.get_keycode_string(trick_keys[i])
		if i == 0 and amount >= 2:
			text += "         " #9 spaces
		elif i == 1 and amount == 3:
			text += "        " #8 spaces

	TextBoxes.text = text

#basically so it can like count up n shi
	if amount >= 1:
		dial_1.visible = true
		dial_1.position = dial_1_pos
	if amount >= 2:
		dial_2.visible = true
		dial_2.position = dial_2_pos
	if amount >= 3:
		dial_3.visible = true
		dial_3.position = dial_3_pos

	cur_key = 0
	input_active = true
	input_locked = false
	succesful = await trick_input_finished

	input_active = false
	boombox.visible = false
	dial_1.visible = false
	dial_2.visible = false
	dial_3.visible = false
	TextBoxes.visible = false
	if(Trick_Count==3):
		Trick_Count = 0

	return succesful


func _input(event):
	if not input_active or input_locked:
		return

	if event is InputEventKey and event.pressed and not event.echo:
		check_key(event.keycode)


func check_key(key):
	if key != trick_keys[cur_key]:
		input_active = false
		trick_input_finished.emit(false)
		return

	input_locked = true

	var dial
	var original_pos

	if cur_key == 0:
		dial = dial_1
		original_pos = dial_1_pos
	elif cur_key == 1:
		dial = dial_2
		original_pos = dial_2_pos
	elif cur_key == 2:
		dial = dial_3
		original_pos = dial_3_pos

	var tween = create_tween()
	tween.tween_property(dial, "position:y", 13, 0.05)
	await tween.finished

	cur_key += 1
	input_locked = false

	if cur_key == len(trick_keys):
		input_active = false
		trick_input_finished.emit(true)

func _process(_delta: float) -> void:
	global_position = player.global_position - Vector2(0,-75)
	print(player.global_position)
	print(global_position)
	

func _ready() -> void:
	dial_1.visible = false
	dial_2.visible = false
	dial_3.visible = false
	boombox.visible = false
	TextBoxes.visible = false
