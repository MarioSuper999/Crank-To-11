extends Camera2D


# Wenn man den Screenshake benutzen will, pass mit grossen zahlen auf!
# Es hat eine Exponentielle Funktion und ich würde Werte unter 1 empfehlen.
# Um Screenshake zu benutzen, muss man camera.shakescreen(intensity) als funktion eingeben.


@onready var noise = FastNoiseLite.new()

var decay : float = 2
var max_offset : Vector2 = Vector2(25,20)
var max_rotation : float = 0.1
var trauma : float = 0.0
var trauma_exponent : int = 3
var noisey : int = 0

func _ready() -> void:
	randomize()
	noise.seed = randi()
	noise.frequency = 0.5
	noise.fractal_octaves = 2

func _process(delta: float) -> void:
	if trauma:
		trauma = max(trauma-decay * delta, 0)
		shake()

func screenshake(intensity):
	trauma = min(trauma + intensity, 1.0)

func shake():
	var amount = pow(trauma, trauma_exponent)
	noisey += 1
	rotation = max_rotation * amount * noise.get_noise_2d(0.0, noisey)
	offset.x = max_offset.x * amount * noise.get_noise_2d(100.0, noisey)
	offset.y = max_offset.y * amount * noise.get_noise_2d(200.0, noisey)
