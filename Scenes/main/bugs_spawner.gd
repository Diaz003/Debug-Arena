extends Node2D

@export var bug_scene: PackedScene
@export var arena := Rect2(60, 60, 1030, 530)   # dentro de las paredes
@export var min_distance := 220.0               # para que nadie salga encima del jugador
@export var max_distance := 400.0

func spawn_bugs(count: int, player: Node2D) -> Array[Node]:
	var bugs: Array[Node] = []
	for i in range(count):
		var bug := bug_scene.instantiate()
		bug.position = _find_place(player.global_position)
		add_child(bug)
		bugs.append(bug)
	return bugs

func _find_place(center: Vector2) -> Vector2:
	while true:
		var place := center + Vector2.from_angle(randf() * TAU) * randf_range(min_distance, max_distance)
		if arena.has_point(place):
			return place
	return center
