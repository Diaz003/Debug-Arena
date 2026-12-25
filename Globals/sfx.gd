extends Node
# Los sonidos cortos. En Opciones llevan su propio volumen, aparte de la música

const SOUNDS := ["shoot", "hit", "kill", "hurt", "wave", "vanish", "warn", "spit", "boss", "move", "click"]

var players := {}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # los de los botones también suenan en la pausa
	for sound in SOUNDS:
		var speaker := AudioStreamPlayer.new()
		speaker.stream = load("res://Audio/sfx/%s.wav" % sound)
		speaker.bus = &"Sounds"
		speaker.max_polyphony = 3   # para que un disparo no corte al anterior
		add_child(speaker)
		players[sound] = speaker

func play(sound: String) -> void:
	players[sound].pitch_scale = randf_range(0.94, 1.06)   # siempre igual cansa
	players[sound].play()
