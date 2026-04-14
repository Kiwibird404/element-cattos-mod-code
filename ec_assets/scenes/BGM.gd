class_name BGM extends AudioStreamPlayer

@export var background_musics: Array[AudioStream]

var base_vol = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	base_vol = volume_db
	
	finished.connect(_on_finish)
	play_random_bgm()

func _process(delta):
	volume_db = base_vol - (1 - glob.music_volume) ** 4 * 80
	pitch_scale += (glob.rate ** 0.1-pitch_scale) * delta * 10

func _on_finish() -> void:
	play_random_bgm()

func play_random_bgm() -> void:
	stream = background_musics.pick_random()
	play()
