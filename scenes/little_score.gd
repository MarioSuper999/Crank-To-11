
extends Sprite2D

@export var spritesheet: Texture2D
@export var curpos : Vector2
@export var spin_speed : float = 0.1

var cur_score = 0


func update_score(multiplier, cur_amount):
	visible = true
	cur_score = 0
	while cur_score != cur_amount:
		if cur_score < cur_amount:
			cur_score += 1
		else:
			cur_score -= 1

		draw_score(multiplier, cur_score)
		await get_tree().create_timer(spin_speed).timeout
		
	#da es nur temporary ist
	visible = false


func draw_score(multiplier, score):
	#notiz für mich:
	#! !! !!! x(o) x(r) 2(o) 3(r) x(p) 0(p) :(

	var source_image = spritesheet.get_image()
	var score_str = str(score)

	#eif extra sachen für multipliers, da man bei 1x gar nichts macht
	var extra = 1
	if multiplier != 1:
		extra = 3

	var new_image = Image.create(roundi((len(score_str) + extra) * 256), 256, 
								 false, Image.FORMAT_RGBA8)

	var cur_x = 0
	var cur_num : Rect2i

	#first draws the appropriate multiplier and x
	#(none if m==1, 2 and o if m==2, 3 and r if m==3, 0 and p if m==0
	#lwk viel if else aber gaht
	if multiplier == 2:
		cur_num = get_cell(5, 1)
		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x

		cur_num = get_cell(3, 1)
		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x

	elif multiplier == 3:
		cur_num = get_cell(6, 1)
		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x

		cur_num = get_cell(4, 1)
		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x

	elif multiplier == 0:
		cur_num = get_cell(8, 1)
		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x

		cur_num = get_cell(7, 1)
		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x


	#alles unten von big_score
	for i in range(len(score_str)):
		var character = int(score_str[i])

		cur_num = get_cell(character, 0)

		new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
		cur_x += cur_num.size.x


	#then appropriate sign (! for m==1, !! for m==2, !!! for m==3 and :( for m==0)

	var punctuation = -1

	if multiplier == 1:
		punctuation = 0
	elif multiplier == 2:
		punctuation = 1
	elif multiplier == 3:
		punctuation = 2
	elif multiplier == 0:
		punctuation = 9

	cur_num = get_cell(punctuation, 1)

	new_image.blit_rect(source_image, cur_num, Vector2i(cur_x, 0))
	cur_x += cur_num.size.x
	new_image = new_image.get_region(Rect2i(0, 0, cur_x, 256))
	texture = ImageTexture.create_from_image(new_image)
	centered = true
	position = curpos + Vector2((cur_x - 256) * scale.x / 2.0, 0)


#gibt ort da es w=10 h=2 ist
func get_cell(column, row):
	var source_image = spritesheet.get_image()
	var x_start = roundi(column * source_image.get_width() / 10.0)
	var x_end = roundi((column + 1) * source_image.get_width() / 10.0)
	var y_start = roundi(row * source_image.get_height() / 2.0)
	var y_end = roundi((row + 1) * source_image.get_height() / 2.0)
	return Rect2i(x_start, y_start, x_end - x_start, y_end - y_start)


func _ready() -> void:
	visible = false
	curpos = position
	draw_score(1, cur_score)
