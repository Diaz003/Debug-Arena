extends Button
# Botón de neón. Va con el ratón y con las flechas e INTRO: el elegido se pone rosa

var quiet := false

func _ready() -> void:
	mouse_entered.connect(grab_focus)
	focus_entered.connect(_on_chosen)
	pressed.connect(Sfx.play.bind("click"))

# Al abrir un menú ya hay uno elegido, pero sin que suene
func choose() -> void:
	quiet = true
	grab_focus()
	quiet = false

func _on_chosen() -> void:
	if not quiet:
		Sfx.play("move")
