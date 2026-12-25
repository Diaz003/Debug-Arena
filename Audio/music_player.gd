extends AudioStreamPlayer

const MENU_VOLUME := -10.0
const GAME_VOLUME := -15.0
const SILENCE := -50.0

@export var fade_duration := 0.8
var tween: Tween   # uno solo: si cambias de pantalla deprisa, manda el último

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func play_menu_music() -> void:
	_change_to(preload("res://Audio/fondo_menu.mp3"), MENU_VOLUME)

func play_game_music() -> void:
	_change_to(preload("res://Audio/fondo_game.mp3"), GAME_VOLUME)

func stop_music() -> void:
	_new_tween()
	tween.tween_property(self, "volume_db", SILENCE, fade_duration)
	tween.tween_callback(stop)

# Baja la que suena, pone la nueva y la sube. Si ya era esa, solo ajusta el volumen
func _change_to(new_stream: AudioStream, volume: float) -> void:
	_new_tween()
	if stream != new_stream or not playing:
		if playing:
			tween.tween_property(self, "volume_db", SILENCE, fade_duration)
		tween.tween_callback(_start.bind(new_stream))
	tween.tween_property(self, "volume_db", volume, fade_duration)

func _start(new_stream: AudioStream) -> void:
	stream = new_stream
	volume_db = SILENCE
	play()

func _new_tween() -> void:
	if tween:
		tween.kill()
	tween = create_tween()
