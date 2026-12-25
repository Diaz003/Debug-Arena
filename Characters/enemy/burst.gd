extends CPUParticles2D
# Los trozos que suelta un enemigo al morir

func _ready() -> void:
	finished.connect(queue_free)
	emitting = true
