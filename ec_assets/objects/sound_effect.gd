class_name SoundEff extends AudioStreamPlayer2D

var base_vol = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	base_vol = volume_db
	update_volume_db()
	glob.sfx_volume_changed.connect(update_volume_db)

func update_volume_db() -> void:
	volume_db = base_vol - (1-glob.sfx_volume)**4 * 80
