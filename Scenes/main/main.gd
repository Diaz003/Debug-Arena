extends Node2D

const HEAL_BETWEEN_WAVES := 25
const KINDS := [["bug"], ["null_pointer"], ["infinite_loop"], ["bug", "null_pointer", "infinite_loop"], ["segmentation_fault"]]
# La arena cambia de color en cada oleada: del azul de siempre al rojo de error
const COLORS := [Color(1, 1, 1), Color(1.15, 1.15, 1.5), Color(1, 1.4, 0.75), Color(2.7, 1.2, 0.5), Color(2.6, 0.5, 0.55)]
const CROSSHAIR := preload("res://UI/Cursor/mira.png")

var alive_bugs := 0
var groups := []   # las tandas que aún no han entrado
var game_ended := false

@onready var player: CharacterBody2D = $player
@onready var arena: Sprite2D = $Sprite2D
@onready var spawner: Node2D = $BugsSpawner
@onready var hud: Control = $UILayer/Hud
@onready var pause_menu: Control = $UILayer/PauseMenu
@onready var winner_overlay: CanvasLayer = $WinnerOverlay

func _ready() -> void:
	get_tree().paused = false
	_use_crosshair(true)
	winner_overlay.visible = false
	pause_menu.visible = false
	arena.modulate = COLORS[GameState.current_level - 1]

	player.died.connect(_on_player_died)
	MusicPlayer.play_game_music()

	await _wait(0.6)
	if not GameState.tutorial_shown:
		await show_tutorial()
	start_wave()

func _process(delta: float) -> void:
	if not game_ended:
		GameState.seconds += delta

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_PAUSED, NOTIFICATION_EXIT_TREE:
			_use_crosshair(false)
		NOTIFICATION_UNPAUSED:
			_use_crosshair(true)
		NOTIFICATION_APPLICATION_FOCUS_OUT:   # si te vas a otra ventana, te espera
			if is_node_ready() and not game_ended and not get_tree().paused:
				pause_menu.open()

# Jugando, una mira. En los menús, la flecha de siempre
func _use_crosshair(on: bool) -> void:
	Input.set_custom_mouse_cursor(CROSSHAIR if on else null, Input.CURSOR_ARROW, CROSSHAIR.get_size() / 2.0 if on else Vector2.ZERO)

func show_tutorial() -> void:
	var tutorial := preload("res://Scenes/main/tutorial.tscn").instantiate()
	$UILayer.add_child(tutorial)
	GameState.tutorial_shown = true
	await tutorial.closed

func start_wave() -> void:
	var index := GameState.current_level - 1
	create_tween().tween_property(arena, "modulate", COLORS[index], 1.0)
	groups = spawner.WAVES[index].duplicate()
	if GameState.is_last_level():
		Sfx.play("boss")
		# Es grande y embiste desde lejos: la cámara se aleja para que quepa
		var tween := create_tween().set_parallel()
		tween.tween_property(player.camera, "zoom", Vector2(1.15, 1.15), 1.2)
		tween.tween_property(player.camera, "limit_top", -127, 1.2)   # el marcador de arriba sigue sin tapar la sala
	else:
		Sfx.play("wave")
	hud.announce(GameState.current_level, GameState.max_level, KINDS[index])

	await _wait(1.4)
	if not game_ended:
		_spawn(groups.pop_front())

func _spawn(group: Dictionary) -> void:
	for bug in spawner.spawn_bugs(group, player):
		alive_bugs += 1
		# Deferred: mueren en mitad de un choque, y ahí Godot no deja meter enemigos nuevos
		bug.died.connect(_on_bug_died, CONNECT_DEFERRED)
		if bug.has_signal("help_wanted"):   # solo lo tiene el jefe
			bug.help_wanted.connect(_spawn, CONNECT_DEFERRED)
			bug.health_changed.connect(hud.set_boss_health)
			bug.died.connect(_on_boss_died, CONNECT_DEFERRED)
			hud.set_boss_health(bug.health, bug.max_health)
	_count_bugs()

func _on_bug_died() -> void:
	alive_bugs -= 1
	GameState.bugs += 1
	_count_bugs()
	if game_ended:
		return

	if not groups.is_empty():
		if alive_bugs <= 2:
			_spawn(groups.pop_front())
	elif alive_bugs == 0:
		_on_wave_cleared()

func _on_boss_died() -> void:
	player.shake(14.0)
	# Sin el jefe, los que había llamado se caen con él
	for bug in get_tree().get_nodes_in_group("enemy"):
		if bug.health > 0:
			bug.die()

func _on_wave_cleared() -> void:
	if GameState.is_last_level():
		_win()
		return
	GameState.current_level += 1
	player.heal(HEAL_BETWEEN_WAVES)
	start_wave()

func _win() -> void:
	game_ended = true
	MusicPlayer.stop_music()
	hud.calm()
	create_tween().tween_property(arena, "modulate", COLORS[0], 0.7)   # arreglado: vuelve el azul
	await _wait(1.0)   # un segundo para ver caer al último
	winner_overlay.visible = true
	get_tree().paused = true

func _on_player_died() -> void:
	if game_ended:
		return
	game_ended = true
	SceneTransition.fade_to_scene("res://Scenes/loser/loser.tscn")

func _count_bugs() -> void:
	var left := alive_bugs
	for group in groups:
		for kind in group:
			left += group[kind]
	hud.set_bugs(left)

# Un temporizador que también se para con la pausa
func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, false).timeout

func _unhandled_input(event: InputEvent) -> void:
	# Con la pausa puesta manda PauseMenu: aquí solo se abre
	if event.is_action_pressed("menu") and not game_ended:
		pause_menu.open()
