extends Control
# Una barra hecha de bloques. Sirve para la vida, para la del jefe, para las oleadas y para el volumen

const OFF := Color(0.1, 0.15, 0.25)
const GAP := 3.0

@export var blocks := 10
@export var max_value := 10.0
@export var value := 10.0: set = _set_value
@export var color := Color(0.1764706, 1, 0.94509804): set = _set_color
@export var drains := false   # si es verdad, lo que se pierde se ve un momento en blanco

var shown := 0.0

func _ready() -> void:
	shown = value

func _process(delta: float) -> void:
	if shown != value:
		shown = maxf(value, shown - max_value * 0.7 * delta) if drains else value
		queue_redraw()

func _draw() -> void:
	var step := (size.x + GAP) / blocks
	for i in blocks:
		var box := Rect2(i * step, 0.0, step - GAP, size.y)
		draw_rect(box, OFF)
		_fill(box, shown / max_value * blocks - i, Color.WHITE)
		_fill(box, value / max_value * blocks - i, color)

# Cada bloque lleva su luz arriba y su sombra abajo
func _fill(box: Rect2, part: float, paint: Color) -> void:
	if part <= 0.0:
		return
	box.size.x *= minf(part, 1.0)
	var edge := Vector2(box.size.x, roundf(box.size.y * 0.25))
	draw_rect(box, paint)
	draw_rect(Rect2(box.position, edge), paint.lightened(0.55))
	draw_rect(Rect2(box.end - edge, edge), paint.darkened(0.35))

func _set_value(new_value: float) -> void:
	value = new_value
	queue_redraw()

func _set_color(new_color: Color) -> void:
	color = new_color
	queue_redraw()
