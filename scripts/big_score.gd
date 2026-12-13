extends Sprite2D

@export var spritesheet: Texture2D
@export var curpos : Vector2
@export var spin_length : float = 1 #soll nur einen sekunde sein

var cur_score = 0


func update_score(score):
	while cur_score != score:
		if cur_score < score:
			cur_score += 1
		else:
			cur_score -= 1

		draw_score(cur_score)

		await get_tree().create_timer(roundi(spin_length/score)).timeout


func draw_score(score):
	var score_str = str(score)

	#Image create(width: int, height: int, use_mipmaps: bool, format: Format) --> uf docs so
	var new_image = Image.create(len(score_str) * 256, 256, false, Image.FORMAT_RGBA8)

	var source_image = spritesheet.get_image()

	for i in range(len(score_str)):
		var character = int(score_str[i]) #da wir 0-9 haben auf spritesheet können wir es eif so machen

		#256x256 or vom sheet
		var cur_num = Rect2i(character * 256, 0, 256, 256)
		var place = Vector2i(i * 256, 0) #wo buchstabe ist aber x256 da es 256px wide ist

		new_image.blit_rect(
			source_image,
			cur_num,
			place
		)

	texture = ImageTexture.create_from_image(new_image)
	centered = true
	position = curpos + Vector2((len(score_str) - 1) * 256 * scale.x / 2.0, 0)


func _ready() -> void:
	curpos = position
	draw_score(cur_score)
