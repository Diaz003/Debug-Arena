extends CharacterBody2D

signal health_changed(current_health: int, max_health: int)
signal died

@export var speed: float = 300.0
@export var max_health: int = 100
@export var hit_pause: float = 0.7   # segundos a salvo después de cada golpe
var health: int = 100
var safe_time := 0.0
var shake_power := 0.0

@onready var dev := $dev
@onready var anim: AnimatedSprite2D = $dev/AnimatedSprite2D
@onready var gun_anchor: Node2D = $GunAnchor
@onready var camera: Camera2D = $Camera2D

func _ready() -> void:
	# Al empezar, avisamos al HUD del estado inicial
	health = max_health
	health_changed.emit(health, max_health)

func _physics_process(delta: float) -> void:
	safe_time = maxf(safe_time - delta, 0.0)
	dev.modulate.a = 0.35 if int(safe_time * 14.0) % 2 == 1 else 1.0   # parpadea mientras está a salvo

	shake_power = move_toward(shake_power, 0.0, 30.0 * delta)
	camera.offset = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * shake_power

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

func take_damage(amount: int, from := "bug") -> void:
	if health <= 0 or safe_time > 0.0:
		return

	safe_time = hit_pause
	health -= amount
	if health < 0:
		health = 0

	health_changed.emit(health, max_health)
	Sfx.play("hurt")
	shake(6.0)

	if health == 0:
		GameState.killer = from
		died.emit()

func heal(amount: int) -> void:
	health = mini(health + amount, max_health)
	health_changed.emit(health, max_health)

# La cámara tiembla: cuanto más fuerte, más dura
func shake(power: float) -> void:
	shake_power = maxf(shake_power, power)
