extends Node
# Lo que se elige en Opciones. Se guarda solo, y la próxima vez sigue igual

signal changed

const FILE := "user://opciones.cfg"
const NORMAL := 8.0    # con el 8, todo suena como se grabó

var music := 8         # de 0 a 10
var sounds := 8
var fullscreen := false
var best_time := 0     # en segundos. 0: aún no te lo has pasado

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_load()
	_apply_volume()
	if fullscreen:
		_apply_window()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F11:
		change("fullscreen", not fullscreen)

func change(option: String, value: Variant) -> void:
	set(option, value)
	if option == "fullscreen":
		_apply_window()
	_apply_volume()
	_save()
	changed.emit()

func _apply_volume() -> void:
	for option in ["music", "sounds"]:
		var bus := AudioServer.get_bus_index(option.capitalize())
		AudioServer.set_bus_mute(bus, get(option) == 0)
		AudioServer.set_bus_volume_db(bus, linear_to_db(maxi(get(option), 1) / NORMAL))

func _apply_window() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED)

func _save() -> void:
	var file := ConfigFile.new()
	for option in ["music", "sounds", "fullscreen", "best_time"]:
		file.set_value("opciones", option, get(option))
	file.save(FILE)

# Si el archivo está roto o alguien lo ha tocado, se queda lo que valga y lo demás, de fábrica
func _load() -> void:
	var file := ConfigFile.new()
	if file.load(FILE) != OK:
		return
	for option in ["music", "sounds", "fullscreen", "best_time"]:
		var saved: Variant = file.get_value("opciones", option, get(option))
		if typeof(saved) == typeof(get(option)):
			set(option, saved)
	music = clampi(music, 0, 10)
	sounds = clampi(sounds, 0, 10)
	best_time = maxi(best_time, 0)
