extends Control

@onready var main_panel: Control = $MainPanel
@onready var options_panel: Control = $OptionsPanel
@onready var opciones_ui: Control = $OptionsPanel/Opciones
@onready var play_button: Button = $MainPanel/Buttons/PlayButton
@onready var best_time: Label = $MainPanel/BestTime

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = false
	best_time.visible = Settings.best_time > 0
	best_time.text = "Mejor tiempo  " + GameState.clock(Settings.best_time)
	opciones_ui.back_pressed.connect(_show_main)
	MusicPlayer.play_menu_music()
	_show_main()

func _input(event: InputEvent) -> void:
	if options_panel.visible and event.is_action_pressed("menu"):
		_show_main()
		get_viewport().set_input_as_handled()

func _show_main() -> void:
	main_panel.visible = true
	options_panel.visible = false
	play_button.choose()

func _show_options() -> void:
	main_panel.visible = false
	options_panel.visible = true

func _on_play_button_pressed() -> void:
	GameState.new_game()
	SceneTransition.fade_to_scene("res://Scenes/main/main.tscn")

func _on_settings_button_pressed() -> void:
	_show_options()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
