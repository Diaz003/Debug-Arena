extends "res://UI/Buttons/neon_button.gd"
# Un volumen: se pincha en la barra, o se cambia con las flechas

@export_enum("music", "sounds") var option := "music"

@onready var bar: Control = $Bar

func _ready() -> void:
	super()
	bar.value = Settings.get(option)

func _gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left", true):
		_change(bar.value - 1)
	elif event.is_action_pressed("ui_right", true):
		_change(bar.value + 1)
	elif event.is_action_pressed("ui_accept"):
		_change(0 if bar.value == 10 else bar.value + 1)
	elif event is InputEventMouse and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
		_change(ceili((event.position.x - bar.position.x) / bar.size.x * 10.0))
	else:
		return
	accept_event()

func _change(new_value: int) -> void:
	new_value = clampi(new_value, 0, 10)
	if new_value == bar.value:
		return
	bar.value = new_value
	Settings.change(option, new_value)
	Sfx.play("move")
