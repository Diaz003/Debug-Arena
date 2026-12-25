extends Node
var return_scene_path: String = "res://Scenes/menu/menu.tscn"
var tutorial_shown: bool = false

# Cada nivel es una oleada y el último es el jefe. Si pierdes, RETRY vuelve a la oleada en la que caíste
var current_level: int = 1
var max_level: int = 5

func is_last_level() -> bool:
	return current_level >= max_level
