# Quién es quién: cómo se llama cada enemigo, qué hace y su dibujo
const INFO := {
	bug = {name = "BUG", does = "Va derecho a por ti", sheet = preload("res://Characters/enemy/idle.png")},
	null_pointer = {name = "NULL POINTER", does = "Desaparece y sale por otro lado", sheet = preload("res://Characters/enemy/null_pointer.png")},
	infinite_loop = {name = "INFINITE LOOP", does = "Corre mucho, pero gira mal", sheet = preload("res://Characters/enemy/infinite_loop.png")},
	segmentation_fault = {name = "SEGMENTATION FAULT", does = "Embiste, escupe y pide ayuda", sheet = preload("res://Characters/enemy/segmentation_fault.png")},
}
