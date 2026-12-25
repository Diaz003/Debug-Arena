extends CharacterBody2D

signal died

@export var speed: float = 80.0
@export var max_health: int = 3
@export var damage: int = 15
var health: int = 0

@onready var health_bar: ProgressBar = $HealthBar
@onready var hit_area: Area2D = $HitArea
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	health = max_health
	health_bar.max_value = max_health
	health_bar.value = health
	anim.play("walk")

func _physics_process(_delta: float) -> void:
	if not player:
		return

	var dir := global_position.direction_to(player.global_position)
	velocity = dir * speed
	move_and_slide()

	if dir.x < 0.0:
		anim.flip_h = true
	elif dir.x > 0.0:
		anim.flip_h = false

	# Mientras te toca, te quita vida: antes solo contaba el primer golpe
	if hit_area.overlaps_body(player):
		player.take_damage(damage)

func take_damage(amount: int) -> void:
	if health <= 0:
		return

	health -= amount
	health_bar.value = health
	if health <= 0:
		died.emit()
		queue_free()
