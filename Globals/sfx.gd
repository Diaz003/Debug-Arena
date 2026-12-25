extends Node
# Los sonidos cortos. Van por el mismo canal que la música: la barra de Opciones los sube y los baja a todos

const SOUNDS := ["shoot", "hit", "kill", "hurt", "wave", "vanish", "warn", "spit", "boss"]

var players := {}

func _ready() -> void:
	for sound in SOUNDS:
		var speaker := AudioStreamPlayer.new()
		speaker.stream = load("res://Audio/sfx/%s.wav" % sound)
		speaker.bus = &"Music"
		speaker.max_polyphony = 3   # para que un disparo no corte al anterior
		add_child(speaker)
		players[sound] = speaker

func play(sound: String) -> void:
	players[sound].pitch_scale = randf_range(0.94, 1.06)   # siempre igual cansa
	players[sound].play()
