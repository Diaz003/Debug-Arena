extends Node2D

const REACH := 95.0   # del jugador a la punta del arma
const ENEMIES := 2    # la capa de los enemigos

@export var fire_rate := 0.2   # segundos entre tiro y tiro si dejas el botón apretado

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D
@onready var anchor: Node2D = get_parent()
@onready var player: Node2D = anchor.get_parent()
@onready var side: float = anchor.position.x + position.x   # lo que se separa del jugador
var BulletScene := preload("res://Weapons/Guns_keyboard/Bullet.tscn")

var muzzle_offset := Vector2(40, 0)
var wait := 0.0
var target := Vector2.ZERO   # adonde apuntas

func _ready() -> void:
	anim.animation_finished.connect(_on_animation_finished)

func _process(delta: float) -> void:
	aim_at(get_global_mouse_position())

	wait -= delta
	if Input.is_action_just_pressed("shoot") or (Input.is_action_pressed("shoot") and wait <= 0.0):
		wait = fire_rate
		play_shoot()
		shoot_bullet()

# El arma se pasa al lado hacia el que apuntas: así no se pone boca abajo
func aim_at(point: Vector2) -> void:
	target = point
	var left := target.x < player.global_position.x
	position.x = (-side if left else side) - anchor.position.x
	# De cerca se apunta desde el cuerpo; si no, el arma se daría la vuelta hacia ti
	var near := clampf((target.distance_to(player.global_position) - 60.0) / 80.0, 0.0, 1.0)
	rotation = (target - player.global_position.lerp(global_position, near)).angle()
	sprite.flip_v = left

func play_shoot() -> void:
	anim.stop()
	anim.play("shoot")
	Sfx.play("shoot")

func shoot_bullet() -> void:
	GameState.shots += 1
	var bullet := BulletScene.instantiate()
	bullet.global_position = _bullet_start()
	# Sale hacia donde apunta el arma, aunque el ratón esté pegado al jugador
	bullet.direction = Vector2.from_angle(rotation)
	get_tree().current_scene.add_child(bullet)

# La punta del arma. Un bicho pegado a ti queda por detrás de la punta: entonces la bala nace en él
func _bullet_start() -> Vector2:
	var body := player.global_position
	var ray := PhysicsRayQueryParameters2D.create(body, body + body.direction_to(target) * REACH, ENEMIES)
	ray.hit_from_inside = true
	var hit := get_world_2d().direct_space_state.intersect_ray(ray)
	return hit.position if hit else global_position + muzzle_offset.rotated(rotation)

func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == &"shoot":
		anim.play("idle")
