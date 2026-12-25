extends "res://Characters/enemy/bug.gd"
# NullPointer: anda a tirones, desaparece un momento y sale por otro lado

@export var seen_time := 2.6     # segundos que se deja ver
@export var hidden_time := 0.7   # segundos que está desaparecido
var clock := 0.0
var turn := 0.0        # cuánto se desvía del camino recto, en radianes
var turn_clock := 0.0

func _ready() -> void:
	super()
	clock = randf_range(1.0, seen_time)   # para que no desaparezcan todos a la vez

func _next_velocity(delta: float) -> Vector2:
	clock -= delta
	turn_clock -= delta
	if turn_clock <= 0.0:
		turn_clock = randf_range(0.2, 0.5)
		turn = randf_range(-1.2, 1.2)
	if clock <= 0.0:
		_vanish()
		return Vector2.ZERO
	return global_position.direction_to(player.global_position).rotated(turn) * speed

func _vanish() -> void:
	clock = seen_time
	Sfx.play("vanish")
	position = get_parent().find_place(player.global_position, 140.0, 260.0)
	appear(hidden_time)
