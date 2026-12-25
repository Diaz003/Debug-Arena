extends "res://Characters/enemy/bug.gd"
# Segmentation Fault, el jefe. Persigue, avisa y ataca: unas veces escupe balas y otras embiste.
# Con menos vida va más deprisa, y dos veces pide ayuda

signal health_changed(current_health: int, max_health: int)
signal help_wanted(bugs: Dictionary)

const BulletScene := preload("res://Weapons/Guns_keyboard/Bullet.tscn")
const HELP := [{bug = 3}, {null_pointer = 1, infinite_loop = 1}]
const DASH_TIME := 0.6
enum {CHASE, WARN, SPIT, DASH}

@export var dash_speed := 430.0
@export var bullet_damage := 10
var state := CHASE
var clock := 2.0
var rage := 0          # 0, 1 y 2: sube al perder cada tercio de la vida
var will_dash := false
var dash_direction := Vector2.ZERO
var rings_left := 0

@onready var lane: Line2D = $Lane

func _ready() -> void:
	super()
	lane.visible = false
	health_changed.emit(health, max_health)

func _next_velocity(delta: float) -> Vector2:
	clock -= delta
	match state:
		CHASE:
			if clock <= 0.0:
				_warn()
			return global_position.direction_to(player.global_position) * (speed + 8.0 * rage)
		WARN:
			anim.offset.x = randf_range(-1.0, 1.0)
			if clock <= 0.0:
				_attack()
		SPIT:
			if clock <= 0.0:
				_spit()
		DASH:
			if clock <= 0.0:
				_chase()
			return dash_direction * _dash_speed()
	return Vector2.ZERO

func _dash_speed() -> float:
	return dash_speed + 40.0 * rage

func _chase() -> void:
	state = CHASE
	clock = 2.2 - 0.5 * rage

# Se para y tiembla. Si va a embestir, enseña por dónde: hay tiempo de apartarse
func _warn() -> void:
	state = WARN
	clock = 0.9
	will_dash = not will_dash
	dash_direction = global_position.direction_to(player.global_position)
	lane.set_point_position(1, dash_direction * _dash_speed() * DASH_TIME)
	lane.visible = will_dash
	Sfx.play("warn")

func _attack() -> void:
	anim.offset.x = 0.0
	lane.visible = false
	if will_dash:
		state = DASH
		clock = DASH_TIME
	else:
		state = SPIT
		rings_left = 1 + rage
		_spit()

# Un anillo de balas. El siguiente sale girado, por los huecos del anterior
func _spit() -> void:
	if rings_left == 0:
		_chase()
		return
	var count := 10 + 2 * rage
	for i in count:
		var bullet := BulletScene.instantiate()
		bullet.from_player = false
		bullet.kind = kind
		bullet.speed = 190.0
		bullet.damage = bullet_damage
		bullet.color = Color(1, 0.85, 0.35)   # amarillas: sobre el rojo se ven bien
		bullet.position = position
		bullet.direction = Vector2.from_angle(TAU * (i + 0.5 * (rings_left % 2)) / count)
		get_parent().add_child(bullet)
	Sfx.play("spit")
	rings_left -= 1
	clock = 0.45

func take_damage(amount: int) -> void:
	super(amount)
	health_changed.emit(health, max_health)
	var lost := 1.0 - float(health) / max_health
	anim.material.set_shader_parameter("breakage", lost)
	if health > 0 and rage < 2 and lost >= (rage + 1) / 3.0:
		help_wanted.emit(HELP[rage])
		rage += 1
