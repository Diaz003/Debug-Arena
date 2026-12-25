extends Control

const LEAVE := "Salir al menú"
const SURE := "¿Seguro?"

@onready var pause_panel: Control = $PausePanel
@onready var options_panel: Control = $OptionsPanel
@onready var opciones_ui: Control = $OptionsPanel/Opciones
@onready var resume_button: Button = $PausePanel/Buttons/ResumeButton
@onready var menu_button: Button = $PausePanel/Buttons/MenuButton

func _ready() -> void:
	visible = false
	opciones_ui.back_pressed.connect(_show_pause)
	menu_button.focus_exited.connect(menu_button.set_text.bind(LEAVE))

func _input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("menu"):
		if options_panel.visible:
			_show_pause()
		else:
			close()
		get_viewport().set_input_as_handled()

func open() -> void:
	visible = true
	get_tree().paused = true
	_show_pause()

func close() -> void:
	get_tree().paused = false
	visible = false

func _show_pause() -> void:
	pause_panel.visible = true
	options_panel.visible = false
	menu_button.text = LEAVE
	resume_button.choose()

func _on_resume_button_pressed() -> void:
	close()

func _on_options_button_pressed() -> void:
	pause_panel.visible = false
	options_panel.visible = true

# La partida no se guarda: antes de perderla, pregunta
func _on_menu_button_pressed() -> void:
	if menu_button.text == LEAVE:
		menu_button.text = SURE
	else:
		SceneTransition.fade_to_scene("res://Scenes/menu/menu.tscn")
