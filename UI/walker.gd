extends Sprite2D
# Un bug andando en el sitio: sale en el menú, en el cartel de cada oleada y en el final

const Bugs := preload("res://Characters/enemy/bugs.gd")

@export_enum("bug", "null_pointer", "infinite_loop", "segmentation_fault") var kind := "bug": set = _set_kind

func _ready() -> void:
	_set_kind(kind)

func _process(_delta: float) -> void:
	frame = Time.get_ticks_msec() / 160 % hframes

func _set_kind(new_kind: String) -> void:
	kind = new_kind
	texture = Bugs.INFO[kind].sheet
	hframes = 3
