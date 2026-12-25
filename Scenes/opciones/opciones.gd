extends Control

signal back_pressed

@onready var first_button: Button = $Rows/MusicButton
@onready var fullscreen_label: Label = $Rows/FullscreenButton/Value

func _ready() -> void:
	visibility_changed.connect(_on_visibility_changed)
	Settings.changed.connect(_update_fullscreen_text)   # también se cambia con F11
	_update_fullscreen_text()

func _on_visibility_changed() -> void:
	if is_visible_in_tree():
		first_button.choose()

func _update_fullscreen_text() -> void:
	fullscreen_label.text = "Sí" if Settings.fullscreen else "No"

func _on_fullscreen_button_pressed() -> void:
	Settings.change("fullscreen", not Settings.fullscreen)

func _on_back_button_pressed() -> void:
	back_pressed.emit()
