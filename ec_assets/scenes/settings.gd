extends Control

@onready var val_fusethres = $ScrollContainer/categories/Gameplay/fusethresval
@onready var val_temp = $ScrollContainer/categories/Gameplay/tempval
@onready var val_box = $ScrollContainer/categories/Gameplay/box_val
@onready var val_hudtransparency = $ScrollContainer/categories/Video/hudtransval
@onready var val_mus = $ScrollContainer/categories/Audio/mvolval
@onready var val_sfx = $ScrollContainer/categories/Audio/svolval

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ScrollContainer/categories/Gameplay/endworld.disabled = !glob.earth_exploded

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	# Slider Value Sync
	if glob.fusion_threshold < 3:
		val_fusethres.text = tr("SETTINGS_G_FUSETHRES") + str(glob.fusion_threshold)
	else:
		val_fusethres.text = tr("SETTINGS_G_NOFUSION")
	val_temp.text = tr("SETTINGS_G_TEMPSLIDER") + str(glob.t_speed)
	if glob.box_x != 10000.1 and glob.box_y != 10000.1:
		val_box.text = tr("SETTINGS_G_BOXSIZE") + "(W:" + str(glob.box_x) + ",H:" + str(glob.box_y).pad_decimals(1) + ")"
	elif glob.box_x != 10000.1 and glob.box_y == 10000.1:
		val_box.text = tr("SETTINGS_G_BOXSIZE") + "(W:" + str(glob.box_x) + ",None)"
	elif glob.box_x == 10000.1 and glob.box_y != 10000.1:
		val_box.text = tr("SETTINGS_G_BOXSIZE") + "(None,H:" + str(glob.box_y).pad_decimals(1) + ")"
	else:
		val_box.text = tr("SETTINGS_G_FLOORONLY")
	
	val_hudtransparency.text = tr("SETTINGS_V_HUDTRANS") + str(glob.hudparency * 100).pad_decimals(0) + "%"
	
	val_sfx.text = tr("SETTINGS_A_SOUNDVOLUME") + str(glob.sfx_volume * 100).pad_decimals(0) + "%"
	val_mus.text = tr("SETTINGS_A_MUSICVOLUME") + str(glob.music_volume * 100).pad_decimals(0) + "%"

# Function to sync options
func sync_options():
	pass

##### Gameplay #####
func _on_explode_toggled(toggled_on: bool) -> void:
	glob.explosions = toggled_on

func _on_opaque_toggled(toggled_on: bool) -> void:
	glob.opaquewalls = toggled_on

func _on_poof_toggled(toggled_on: bool) -> void:
	glob.poof = toggled_on

func _on_weak_toggled(toggled_on: bool) -> void:
	glob.weakforce = toggled_on

func _on_ai_toggled(toggled_on: bool) -> void:
	glob.catto_ai = toggled_on

func _on_rotate_toggled(toggled_on: bool) -> void:
	glob.catto_rotat = toggled_on

func _on_endworld_toggled(toggled_on: bool) -> void:
	glob.endable_world = toggled_on

func _on_ray_toggled(toggled_on: bool) -> void:
	glob.weak_ray_instant = toggled_on

func _on_drag_toggled(toggled_on: bool) -> void:
	glob.lcdrag = toggled_on

func _on_fusethres_value_changed(value: float) -> void:
	glob.fusion_threshold = value

func _on_temp_value_changed(value: float) -> void:
	glob.t_speed = value

func _on_box_x_value_changed(value: float) -> void:
	glob.box_x = value

func _on_box_y_value_changed(value: float) -> void:
	glob.box_y = value


##### Video #####
func _on_scale_toggled(toggled_on: bool) -> void:
	glob.hudscaling = toggled_on

func _on_hudtrans_value_changed(value: float) -> void:
	glob.hudparency = value

func _on_lowperf_toggled(toggled_on: bool) -> void:
	glob.lowperf = toggled_on
	if glob.lowperf == true:
		Engine.physics_ticks_per_second = 15
	else:
		Engine.physics_ticks_per_second = 60

func _on_frameskip_toggled(toggled_on: bool) -> void:
	glob.frameskip = toggled_on
	if glob.frameskip == true:
		Engine.max_physics_steps_per_frame = 8
	else:
		Engine.max_physics_steps_per_frame = 1


##### Audio #####
func _on_svol_value_changed(value: float) -> void:
	glob.sfx_volume = value
	
func _on_mvol_value_changed(value: float) -> void:
	glob.music_volume = value
