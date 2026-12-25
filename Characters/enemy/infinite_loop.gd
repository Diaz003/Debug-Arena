extends "res://Characters/enemy/bug.gd"
# Infinite Loop: corre mucho pero gira mal. Si te mueves se pasa de largo y vuelve dando la vuelta

@export var turn_speed := 2.8   # radianes por segundo
var heading := Vector2.ZERO
var trail_clock := 0.0

func _next_velocity(delta: float) -> Vector2:
	var goal := global_position.direction_to(player.global_position)
	if heading == Vector2.ZERO:
		heading = goal
	elif get_slide_collision_count() > 0:
		heading = heading.bounce(get_slide_collision(0).get_normal())   # rebota en las paredes
	heading = heading.rotated(clampf(heading.angle_to(goal), -turn_speed * delta, turn_speed * delta))

	trail_clock -= delta
	if trail_clock <= 0.0:
		trail_clock = 0.05
		_leave_trail()
	return heading * speed

# Copias de sí mismo que se borran: así se ve la vuelta que ha dado
func _leave_trail() -> void:
	var copy := Sprite2D.new()
	copy.texture = anim.sprite_frames.get_frame_texture(anim.animation, anim.frame)
	copy.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	copy.flip_h = anim.flip_h
	copy.modulate.a = 0.35
	get_parent().add_child(copy)
	get_parent().move_child(copy, 0)
	copy.global_position = anim.global_position
	var tween := copy.create_tween()
	tween.tween_property(copy, "modulate:a", 0.0, 0.35)
	tween.tween_callback(copy.queue_free)
