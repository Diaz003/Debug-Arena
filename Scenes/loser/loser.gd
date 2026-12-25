extends Control

const Bugs := preload("res://Characters/enemy/bugs.gd")

@onready var sfx_player: AudioStreamPlayer = $SfxPlayer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = false   # ← NO pausar al entrar en loser
	sfx_player.play()

	$Killer.kind = GameState.killer
	$KillerLabel.text = "Te ha tumbado un " + Bugs.INFO[GameState.killer].name
	$Summary.show_rows([
		["Oleada", "%d de %d" % [GameState.current_level, GameState.max_level]],
		["Bugs eliminados", str(GameState.bugs)],
		["Puntería", "%d %%" % GameState.accuracy()],
		["Tiempo", GameState.clock(GameState.seconds)],
	])
	$Buttons/RetryButton.choose()

func _on_retry_button_pressed() -> void:
	SceneTransition.fade_to_scene("res://Scenes/main/main.tscn")

func _on_exit_button_pressed() -> void:
	SceneTransition.fade_to_scene("res://Scenes/menu/menu.tscn")
