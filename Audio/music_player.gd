extends AudioStreamPlayer

const MENU_VOLUME := -10.0
const GAME_VOLUME := -15.0

@export var fade_duration := 1.0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func play_menu_music() -> void:
	await _change_to(preload("res://Audio/fondo_menu.mp3"), MENU_VOLUME)

func play_game_music() -> void:
	await _change_to(preload("res://Audio/fondo_game.mp3"), GAME_VOLUME)

func stop_music() -> void:
	await _fade_out()
	stop()

func _change_to(new_stream: AudioStream, volume: float) -> void:
	if stream != new_stream:
		await _fade_out()
		stream = new_stream
	await _fade_in(volume)

# El volumen se dice siempre: si se leyera el que hay, tras un stop_music() se quedaría mudo
func _fade_in(volume: float) -> void:
	volume_db = -80.0
	if not playing:
		play()
	var tween := create_tween()
	tween.tween_property(self, "volume_db", volume, fade_duration)
	await tween.finished

func _fade_out() -> void:
	if not playing:
		return
	var tween := create_tween()
	tween.tween_property(self, "volume_db", -80.0, fade_duration)
	await tween.finished
