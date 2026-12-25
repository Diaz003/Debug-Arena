extends Node2D

# Qué sale en cada oleada. Cada una enseña algo nuevo, y la cuarta lo junta todo.
# Una oleada puede ir por tandas: la siguiente entra cuando quedan dos enemigos o menos
const WAVES := [
	[{bug = 5}, {bug = 5}],
	[{bug = 4, null_pointer = 2}, {bug = 2, null_pointer = 3}, {bug = 3, null_pointer = 3}],
	[{bug = 4, infinite_loop = 1}, {bug = 4, infinite_loop = 2}, {bug = 3, infinite_loop = 3}],
	[{bug = 4, null_pointer = 2, infinite_loop = 1}, {bug = 2, null_pointer = 3, infinite_loop = 2}, {bug = 4, null_pointer = 2, infinite_loop = 2}],
	[{segmentation_fault = 1}],
]

@export var bug_scene: PackedScene
@export var null_pointer_scene: PackedScene
@export var infinite_loop_scene: PackedScene
@export var segmentation_fault_scene: PackedScene
@export var arena := Rect2(60, 60, 1030, 530)   # dentro de las paredes
@export var min_distance := 220.0               # para que nadie salga encima del jugador
@export var max_distance := 400.0

@onready var scenes := {
	bug = bug_scene,
	null_pointer = null_pointer_scene,
	infinite_loop = infinite_loop_scene,
	segmentation_fault = segmentation_fault_scene,
}

# group dice cuántos hay de cada: {bug = 3, null_pointer = 2}
func spawn_bugs(group: Dictionary, player: Node2D) -> Array[Node]:
	var bugs: Array[Node] = []
	for kind in group:
		for i in range(group[kind]):
			var bug: Node2D = scenes[kind].instantiate()
			bug.kind = kind
			bug.position = find_place(player.global_position, min_distance, max_distance)
			add_child(bug)
			bugs.append(bug)
	return bugs

func find_place(center: Vector2, nearest: float, farthest: float) -> Vector2:
	while true:
		var place := center + Vector2.from_angle(randf() * TAU) * randf_range(nearest, farthest)
		if arena.has_point(place):
			return place
	return center
