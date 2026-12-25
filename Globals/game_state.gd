extends Node

var tutorial_shown: bool = false

# Cada nivel es una oleada y el último es el jefe. Si pierdes, REINTENTAR vuelve a la oleada en la que caíste
var current_level: int = 1
var max_level: int = 5

# Lo que sale en el resumen del final
var bugs := 0          # los que has eliminado
var shots := 0
var hits := 0
var seconds := 0.0
var killer := "bug"    # quién te ha tumbado

func new_game() -> void:
	current_level = 1
	bugs = 0
	shots = 0
	hits = 0
	seconds = 0.0

func is_last_level() -> bool:
	return current_level >= max_level

func accuracy() -> int:
	return mini(roundi(100.0 * hits / maxi(shots, 1)), 100)

func clock(time: float) -> String:
	return "%d:%02d" % [floori(time / 60.0), int(time) % 60]
