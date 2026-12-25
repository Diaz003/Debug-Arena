extends Control

@onready var sfx_player: AudioStreamPlayer = $SfxPlayer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visibility_changed.connect(_play_when_visible)
	_play_when_visible()

# La partida lo lleva dentro, escondido: el sonido espera a que se vea
func _play_when_visible() -> void:
	if is_visible_in_tree():
		sfx_player.play()

func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	await SceneTransition.fade_to_scene("res://Scenes/menu/menu.tscn")
