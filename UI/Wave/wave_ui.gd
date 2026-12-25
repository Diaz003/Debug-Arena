extends Control
# Arriba, la oleada y los enemigos que quedan. En el centro, el cartel que anuncia cada una

@onready var wave_label: Label = $WaveLabel
@onready var bugs_label: Label = $BugsLabel
@onready var banner: VBoxContainer = $Banner
@onready var title: Label = $Banner/Title
@onready var subtitle: Label = $Banner/Subtitle
@onready var boss: Control = $Boss
@onready var boss_bar: ProgressBar = $Boss/BossBar

func _ready() -> void:
	banner.visible = false
	boss.visible = false
	wave_label.text = ""
	bugs_label.text = ""

func announce(level: int, max_level: int, enemy: String) -> void:
	wave_label.text = "WAVE  %d  OF  %d" % [level, max_level]
	bugs_label.text = ""
	title.text = "FINAL  BOSS" if level == max_level else "WAVE  %d" % level
	subtitle.text = enemy.replace(" ", "   ")   # el espacio de esta letra es muy estrecho
	banner.visible = true
	banner.modulate.a = 1.0
	subtitle.visible_ratio = 0.0

	var tween := create_tween()
	tween.tween_property(subtitle, "visible_ratio", 1.0, 0.5)   # se escribe solo, como en un editor
	tween.tween_interval(0.9)
	tween.tween_property(banner, "modulate:a", 0.0, 0.4)
	tween.tween_callback(banner.hide)

func set_bugs(count: int) -> void:
	bugs_label.text = "BUGS  %d" % count if count > 0 else ""

func set_boss_health(current_health: int, max_health: int) -> void:
	boss.visible = current_health > 0
	boss_bar.max_value = max_health
	boss_bar.value = current_health
