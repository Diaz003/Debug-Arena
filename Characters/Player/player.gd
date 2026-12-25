extends CharacterBody2D

signal health_changed(current_health: int, max_health: int)
signal died

@export var speed: float = 300.0
@export var max_health: int = 100
@export var hit_pause: float = 0.7   # segundos a salvo después de cada golpe
var health: int = 100
var safe_time := 0.0

@onready var dev := $dev
@onready var anim: AnimatedSprite2D = $dev/AnimatedSprite2D
@onready var gun_anchor: Node2D = $GunAnchor

func _ready() -> void:
	# Al empezar, avisamos al HUD del estado inicial
	health = max_health
	health_changed.emit(health, max_health)

func _physics_process(delta: float) -> void:
	safe_time = maxf(safe_time - delta, 0.0)

	var direction := Input.get_vector("izquierda", "derecha", "delante", "atras")
	velocity = direction * speed
	move_and_slide()

	if velocity.length() > 0.0:
		dev.play_walk_animation()
		if velocity.x < 0.0:
			anim.flip_h = true
		elif velocity.x > 0.0:
			anim.flip_h = false
	else:
		dev.play_idle_animation()

func take_damage(amount: int) -> void:
	if health <= 0 or safe_time > 0.0:
		return

	safe_time = hit_pause
	health -= amount
	if health < 0:
		health = 0

	health_changed.emit(health, max_health)

	if health == 0:
		died.emit()
