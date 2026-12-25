extends Control
# Arriba, tu vida, la oleada y los bugs que quedan. En el centro, el cartel que anuncia cada una

const Bugs := preload("res://Characters/enemy/bugs.gd")
const Walker := preload("res://UI/walker.gd")
const CYAN := Color(0.1764706, 1, 0.94509804)
const AMBER := Color(1, 0.75, 0.2)
const RED := Color(1, 0.2, 0.3)
const LOW := 0.3   # con menos vida que esto, los bordes avisan en rojo

var flash := 0.0   # el fogonazo de un golpe, que se va apagando
var in_danger := false
var banner_tween: Tween

@onready var hurt: TextureRect = $Hurt
@onready var face: TextureRect = $Face
@onready var life: Control = $Life
@onready var life_label: Label = $LifeLabel
@onready var wave: Control = $Wave
@onready var wave_label: Label = $Wave/WaveLabel
@onready var steps: Control = $Wave/Steps
@onready var bugs_label: Label = $BugsLabel
@onready var bug_icon: Sprite2D = $BugIcon
@onready var boss: Control = $Boss
@onready var boss_bar: Control = $Boss/BossBar
@onready var banner: Control = $Banner
@onready var title: Label = $Banner/Title
@onready var subtitle: Label = $Banner/Subtitle
@onready var does: Label = $Banner/Does
@onready var walkers: Node2D = $Banner/Walkers

func _ready() -> void:
	banner.visible = false
	boss.visible = false
	set_bugs(0)
	var player := get_tree().get_first_node_in_group("player")
	player.health_changed.connect(_on_health_changed)
	life.value = player.health
	_on_health_changed(player.health, player.max_health)

func _process(delta: float) -> void:
	flash = move_toward(flash, 0.0, 2.0 * delta)
	var alarm := 0.35 + 0.15 * sin(Time.get_ticks_msec() * 0.007) if in_danger else 0.0
	hurt.modulate.a = maxf(flash, alarm)
	face.modulate = Color.WHITE.lerp(RED, flash)

func _on_health_changed(current_health: int, max_health: int) -> void:
	if current_health < life.value:
		flash = 1.0
	in_danger = current_health < LOW * max_health
	life.max_value = max_health
	life.value = current_health
	life.color = RED if in_danger else AMBER if current_health <= 0.6 * max_health else CYAN
	life_label.text = str(current_health)
	life_label.add_theme_color_override("font_color", life.color)

# Al ganar se acabó el peligro, aunque te quede poca vida
func calm() -> void:
	in_danger = false
	flash = 0.0
	hurt.modulate.a = 0.0

func announce(level: int, max_level: int, kinds: Array) -> void:
	wave_label.text = "OLEADA %d DE %d" % [level, max_level]
	steps.value = level
	set_bugs(0)

	var together := kinds.size() > 1
	title.text = "JEFE FINAL" if level == max_level else "OLEADA %d" % level
	subtitle.text = "TODOS A LA VEZ" if together else Bugs.INFO[kinds[0]].name
	does.text = "Los tres de antes, juntos" if together else Bugs.INFO[kinds[0]].does
	_fill_walkers(kinds)

	subtitle.visible_ratio = 0.0
	banner.visible = true
	banner.scale.y = 0.0
	if banner_tween:
		banner_tween.kill()
	banner_tween = create_tween()
	banner_tween.tween_property(banner, "scale:y", 1.0, 0.15)
	banner_tween.tween_property(subtitle, "visible_ratio", 1.0, 0.45)   # se escribe solo, como en un editor
	banner_tween.tween_interval(1.4)
	banner_tween.tween_property(banner, "scale:y", 0.0, 0.15)
	banner_tween.tween_callback(banner.hide)

# Los de la oleada, a los dos lados del cartel y mirando hacia el centro
func _fill_walkers(kinds: Array) -> void:
	for walker in walkers.get_children():
		walker.queue_free()
	for side in [-1, 1]:
		for i in kinds.size():
			var walker := Walker.new()
			walker.kind = kinds[i]
			walker.scale = Vector2(3, 3)
			walker.flip_h = side == 1
			walker.position.x = side * (330 + 88 * i)
			walkers.add_child(walker)

func set_bugs(count: int) -> void:
	bugs_label.text = str(count) if count > 0 else ""
	bug_icon.visible = count > 0

func set_boss_health(current_health: int, max_health: int) -> void:
	boss.visible = current_health > 0
	wave.visible = not boss.visible
	boss_bar.max_value = max_health
	boss_bar.value = current_health
