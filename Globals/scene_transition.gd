extends CanvasLayer
# Tapa la pantalla con bloques, cambia de escena y los quita

@onready var fade: ColorRect = $Fade

var changing := false   # para que dos clics seguidos no cambien de escena dos veces
var tween: Tween

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	fade.visible = false

func fade_to_scene(target_scene: String) -> void:
	if changing:
		return
	changing = true
	fade.visible = true
	await _cover(1.0, 0.45)

	get_tree().change_scene_to_file(target_scene)
	changing = false
	await _cover(0.0, 0.4)
	fade.visible = false

func _cover(amount: float, seconds: float) -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(fade.material, "shader_parameter/covered", amount, seconds)
	await tween.finished
