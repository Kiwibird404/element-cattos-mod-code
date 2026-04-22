extends Control

# Labels
@onready var val_fusethres = $ScrollContainer/categories/Gameplay/fusethresval
@onready var val_temp = $ScrollContainer/categories/Gameplay/tempval
@onready var val_box = $ScrollContainer/categories/Gameplay/box_val
@onready var val_hudscale = $ScrollContainer/categories/Video/scaleval
@onready var val_hudtransparency = $ScrollContainer/categories/Video/hudtransval
@onready var val_lang = $ScrollContainer/categories/Video/langinfo
@onready var val_mus = $ScrollContainer/categories/Audio/mvolval
@onready var val_sfx = $ScrollContainer/categories/Audio/svolval

# Control Nodes
@onready var base = $ScrollContainer
@onready var explode = $ScrollContainer/categories/Gameplay/explode
@onready var opaque = $ScrollContainer/categories/Gameplay/opaque
@onready var poof = $ScrollContainer/categories/Gameplay/poof
@onready var weak = $ScrollContainer/categories/Gameplay/weak
@onready var ai = $ScrollContainer/categories/Gameplay/ai
@onready var rotate = $ScrollContainer/categories/Gameplay/rotate
@onready var endworld = $ScrollContainer/categories/Gameplay/endworld
@onready var ray = $ScrollContainer/categories/Gameplay/ray
@onready var drag = $ScrollContainer/categories/Gameplay/drag
@onready var fusethres = $ScrollContainer/categories/Gameplay/fusethres
@onready var temp = $ScrollContainer/categories/Gameplay/temp
@onready var box_x = $ScrollContainer/categories/Gameplay/box_x
@onready var box_y = $ScrollContainer/categories/Gameplay/box_y

@onready var hud_scale = $ScrollContainer/categories/Video/scale
@onready var hud_trans = $ScrollContainer/categories/Video/hudtrans
@onready var lowperf = $ScrollContainer/categories/Video/lowperf
@onready var frameskip = $ScrollContainer/categories/Video/frameskip
@onready var lang = $ScrollContainer/categories/Video/lang
@onready var vibrate = $ScrollContainer/categories/Video/vibrate

@onready var sfx = $ScrollContainer/categories/Audio/svol
@onready var mus = $ScrollContainer/categories/Audio/mvol

@onready var d_base = $ScrollContainer/categories/Debug
@onready var d_catto = $ScrollContainer/categories/Debug/catto_verbose
@onready var d_particle = $ScrollContainer/categories/Debug/particle_verbose

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	d_base.visible = OS.is_debug_build()
	endworld.disabled = !glob.earth_exploded

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	val_lang.text = tr("SETTINGS_V_LANGSELECT") + ":"
	
	# Slider Value Sync
	if glob.fusion_threshold < 3:
		val_fusethres.text = tr("SETTINGS_G_FUSETHRES") + ": " + str(glob.fusion_threshold)
	else:
		val_fusethres.text = tr("SETTINGS_G_NOFUSION")
	val_temp.text = tr("SETTINGS_G_TEMPSLIDER") + ": " + str(glob.t_speed)
	if glob.box_x != 10000.1 and glob.box_y != 10000.1:
		val_box.text = tr("SETTINGS_G_BOXSIZE") + ": " + "(W:" + str(glob.box_x) + ",H:" + str(glob.box_y).pad_decimals(1) + ")"
	elif glob.box_x != 10000.1 and glob.box_y == 10000.1:
		val_box.text = tr("SETTINGS_G_BOXSIZE") + ": " + "(W:" + str(glob.box_x) + ",None)"
	elif glob.box_x == 10000.1 and glob.box_y != 10000.1:
		val_box.text = tr("SETTINGS_G_BOXSIZE") + ": " + "(None,H:" + str(glob.box_y).pad_decimals(1) + ")"
	else:
		val_box.text = tr("SETTINGS_G_FLOORONLY")
	
	val_hudscale.text = tr("SETTINGS_V_SCALEHUD") + ": x" + str(glob.hudscale)
	val_hudtransparency.text = tr("SETTINGS_V_HUDTRANS") + ": " + str(glob.hudparency * 100).pad_decimals(0) + "%"
	
	val_sfx.text = tr("SETTINGS_A_SOUNDVOLUME") + ": " + str(glob.sfx_volume * 100).pad_decimals(0) + "%"
	val_mus.text = tr("SETTINGS_A_MUSICVOLUME") + ": " + str(glob.music_volume * 100).pad_decimals(0) + "%"
	

# Function to sync options
func sync_options():
	explode.button_pressed = glob.explosions
	opaque.button_pressed = glob.opaquewalls
	poof.button_pressed = glob.poof
	weak.button_pressed = glob.weakforce
	ai.button_pressed =  glob.catto_ai
	rotate.button_pressed = glob.catto_rotat
	endworld.button_pressed = glob.endable_world
	ray.button_pressed = glob.weak_ray_instant
	drag.button_pressed = glob.lcdrag
	fusethres.value = glob.fusion_threshold
	temp.value = glob.t_speed
	box_x.value = glob.box_x
	box_y.value = glob.box_y
	
	lowperf.button_pressed = glob.lowperf
	frameskip.button_pressed = glob.frameskip
	hud_scale.value = glob.hudscale
	hud_trans.value = glob.hudparency
	lang.selected = glob.language
	vibrate.button_pressed = glob.vibrate
	
	sfx.value = glob.sfx_volume
	mus.value = glob.music_volume
	
	d_catto.button_pressed = glob.d_verbose_cattos
	d_particle.button_pressed = glob.d_verbose_particles
	
	

func _on_hudanims_animation_started(_anim_name: StringName) -> void:
	sync_options()
	glob.save()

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
func _on_scale_value_changed(value: float) -> void:
	glob.hudscale = value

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

func _on_lang_item_selected(index: int) -> void:
	glob.language = index
	glob.update_lang()
	
func _on_vibrate_toggled(toggled_on: bool) -> void:
	glob.vibrate = toggled_on

##### Audio #####
func _on_svol_value_changed(value: float) -> void:
	glob.sfx_volume = value
	
func _on_mvol_value_changed(value: float) -> void:
	glob.music_volume = value
	
##### Debug #####
func _on_catto_verbose_toggled(toggled_on: bool) -> void:
	glob.d_verbose_cattos = toggled_on


func _on_particle_verbose_toggled(toggled_on: bool) -> void:
	glob.d_verbose_particles = toggled_on
