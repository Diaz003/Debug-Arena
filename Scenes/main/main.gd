extends Node2D

const BUGS := 5

var alive_bugs := 0
var game_ended := false

@onready var player: CharacterBody2D = $player
@onready var pause_menu: Control = $UILayer/PauseMenu
@onready var winner_overlay: CanvasLayer = $WinnerOverlay

func _ready() -> void:
	get_tree().paused = false
	winner_overlay.visible = false
	pause_menu.visible = false

	player.died.connect(_on_player_died)
	MusicPlayer.play_game_music()
	spawn_bugs()

	await get_tree().create_timer(0.6).timeout
	show_tutorial()

func spawn_bugs() -> void:
	for bug in $BugsSpawner.spawn_bugs(BUGS, player):
		bug.died.connect(_on_bug_died)
		alive_bugs += 1

func show_tutorial() -> void:
	if not GameState.tutorial_shown:
		var tutorial := preload("res://Scenes/main/tutorial.tscn").instantiate()
		$UILayer.add_child(tutorial)
		GameState.tutorial_shown = true

func _on_bug_died() -> void:
	alive_bugs -= 1
	if alive_bugs > 0 or game_ended:
		return

	game_ended = true
	MusicPlayer.stop_music()
	winner_overlay.visible = true
	get_tree().paused = true

func _on_player_died() -> void:
	if game_ended:
		return
	game_ended = true
	await SceneTransition.fade_to_scene("res://Scenes/loser/loser.tscn")

func _unhandled_input(event: InputEvent) -> void:
	# Con la pausa puesta manda PauseMenu: aquí solo se abre
	if event.is_action_pressed("menu") and not game_ended:
		pause_menu.open()
