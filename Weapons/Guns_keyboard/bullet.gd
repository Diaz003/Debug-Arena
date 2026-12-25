extends Area2D

@export var speed: float = 600.0
@export var max_distance: float = 800.0
@export var from_player: bool = true   # true = bala del jugador, false = bala de enemigo
@export var damage: int = 1
@export var color := Color(0.8246753, 0.0010858297, 0.90494406)

var kind := ""   # si es de un enemigo, de cuál
var direction: Vector2 = Vector2.ZERO
var start_position: Vector2

func _ready() -> void:
	start_position = global_position
	$ColorRect.color = color

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta

	if global_position.distance_to(start_position) > max_distance:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	# Las paredes no tienen vida: la bala se acaba ahí
	if not body.has_method("take_damage"):
		queue_free()
		return

	# La del jugador solo daña a los enemigos, y la de un enemigo solo al jugador
	if from_player and body.is_in_group("enemy"):
		GameState.hits += 1
		body.take_damage(damage)
		queue_free()
	elif not from_player and body.is_in_group("player"):
		body.take_damage(damage, kind)
		queue_free()
