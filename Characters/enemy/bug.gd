extends CharacterBody2D
# El bug de toda la vida. Los demás enemigos parten de este y solo cambian cómo se mueven

signal died

const BurstScene := preload("res://Characters/enemy/Burst.tscn")
const WARNING := 0.6   # segundos que parpadea antes de aparecer

@export var speed: float = 80.0
@export var max_health: int = 3
@export var damage: int = 15
@export var color := Color(0.35, 0.1, 0.6)   # el de los trozos que suelta al morir
var kind := "bug"         # cuál de ellos es: se lo dice BugsSpawner
var health: int = 0
var awake := false        # mientras aparece no hace daño ni lo recibe
var appear_in := 0.0

@onready var health_bar: ProgressBar = $HealthBar
@onready var hit_area: Area2D = $HitArea
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = get_tree().get_first_node_in_group("player")
@onready var layer := collision_layer

func _ready() -> void:
	health = max_health
	health_bar.max_value = max_health
	health_bar.value = health
	anim.play("walk")
	appear()

func _physics_process(delta: float) -> void:
	if not player:
		return
	if not awake:
		_wait_to_appear(delta)
		return

	velocity = _next_velocity(delta)
	move_and_slide()

	if velocity.x < 0.0:
		anim.flip_h = true
	elif velocity.x > 0.0:
		anim.flip_h = false

	# Mientras te toca, te quita vida: antes solo contaba el primer golpe
	if hit_area.overlaps_body(player):
		player.take_damage(damage, kind)

# Cada enemigo cambia esta función: hacia dónde va y a qué velocidad
func _next_velocity(_delta: float) -> Vector2:
	return global_position.direction_to(player.global_position) * speed

# Primero no se le ve (hidden_time) y luego parpadea para avisar de dónde sale
func appear(hidden_time := 0.0) -> void:
	awake = false
	appear_in = hidden_time + WARNING
	collision_layer = 0
	anim.visible = false
	health_bar.visible = false

func _wait_to_appear(delta: float) -> void:
	appear_in -= delta
	anim.visible = appear_in < WARNING and int(appear_in * 16.0) % 2 == 0
	if appear_in <= 0.0:
		awake = true
		collision_layer = layer
		anim.visible = true
		health_bar.visible = health < max_health   # sale con el primer golpe

func take_damage(amount: int) -> void:
	if health <= 0 or not awake:
		return

	health -= amount
	health_bar.value = health
	health_bar.visible = true
	if health <= 0:
		die()
		return

	Sfx.play("hit")
	anim.modulate = Color(4, 4, 4)   # un destello, para que se note el tiro
	create_tween().tween_property(anim, "modulate", Color.WHITE, 0.12)

func die() -> void:
	health = 0
	Sfx.play("kill")
	var burst := BurstScene.instantiate()
	burst.color = color
	burst.position = position
	get_parent().add_child(burst)
	died.emit()
	queue_free()
