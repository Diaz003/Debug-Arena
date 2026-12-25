extends Control

@onready var sfx_player: AudioStreamPlayer = $SfxPlayer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visibility_changed.connect(_on_visibility_changed)
	_on_visibility_changed()

# La partida lo lleva dentro, escondido: todo espera a que se vea
func _on_visibility_changed() -> void:
	if not is_visible_in_tree():
		return
	sfx_player.play()

	var time := int(GameState.seconds)
	var is_record := Settings.best_time == 0 or time < Settings.best_time
	if is_record:
		Settings.change("best_time", time)
	$Summary.show_rows([
		["Bugs eliminados", str(GameState.bugs)],
		["Puntería", "%d %%" % GameState.accuracy()],
		["Tiempo", GameState.clock(time)],
		["¡Nuevo récord!" if is_record else "Mejor tiempo", GameState.clock(Settings.best_time)],
	])
	$Buttons/AgainButton.choose()

func _on_again_button_pressed() -> void:
	GameState.new_game()
	SceneTransition.fade_to_scene("res://Scenes/main/main.tscn")

func _on_exit_button_pressed() -> void:
	SceneTransition.fade_to_scene("res://Scenes/menu/menu.tscn")
