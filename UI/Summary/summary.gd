extends PanelContainer
# El resumen de la partida. Las líneas salen de una en una

@onready var rows: VBoxContainer = $Rows

func show_rows(lines: Array) -> void:
	for line in lines:
		var row := HBoxContainer.new()
		row.modulate.a = 0.0
		row.add_child(_label(line[0], &"Label"))
		var value := _label(line[1], &"Neon")
		value.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		value.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		row.add_child(value)
		rows.add_child(row)

	var tween := create_tween()
	tween.tween_interval(0.4)
	for row in rows.get_children():
		tween.tween_callback(Sfx.play.bind("move"))
		tween.tween_property(row, "modulate:a", 1.0, 0.05)
		tween.tween_interval(0.12)

func _label(text: String, style: StringName) -> Label:
	var label := Label.new()
	label.text = text
	label.theme_type_variation = style
	return label
