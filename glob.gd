extends Node

signal sfx_volume_changed

var config = ConfigFile.new() # Config values
var path = "user://settings.cfg"
var err = config.load("user://settings.cfg")

var camera = null
var selected = null

var rate = 1.0
var temperature = 293.15
var t_power = 0.0
var pressure = 1.0
var air_density = 1.3
var gravity = 9.81
var dragging = false
var lcdrag = false

var spawning = null
var inv_open = false
var spawn_nucleus = false
var inv_selected = null
@warning_ignore("shadowed_global_identifier")
var tool = 0

var cattos = 0
var particles = 0

var pause = false
var explosions = true
var opaquewalls = false
var music_volume = 1.0
var sfx_volume = 1.0:
	set(value):
		if value != sfx_volume:
			sfx_volume = value
			sfx_volume_changed.emit()
var t_speed = 1.0
var fusion_threshold = 1.0
var weakforce = true
var endable_world = true
var hudscale = 1.0
var poof = true
var catto_ai = true
var catto_rotat = true
var weak_ray_instant = false

var chemistry = false

var helpmode = false
var tutorial = true
var earth_exploded = false

var hudparency = 1.0

# play area variables
var box_x = 2500.0
var box_y = 0.0

var lowperf = false
var frameskip = false
var explosion = 0
var language = 0
var vibrate = false

var d_verbose_cattos = true
var d_verbose_particles = true

const RED_CURVE: Curve = preload("uid://bokx4v3vhsebc")
const GREEN_CURVE: Curve = preload("uid://dyyrn0ii34m8x")
const BLUE_CURVE: Curve = preload("uid://b0drymq7shedx")
const DRAPER_POINT: Curve = preload("uid://3m70iivux11n")

# Called when the node enters the scene tree for the first time.
func _ready():
	OS.request_permissions()
	load_cfg()
	update_lang()
	if glob.lowperf == true:
		Engine.physics_ticks_per_second = 15
	else:
		Engine.physics_ticks_per_second = 60
	if glob.frameskip == true:
		Engine.max_physics_steps_per_frame = 8
	else:
		Engine.max_physics_steps_per_frame = 1
	if err != OK:
		pass
		
	# Threaded loading
	ResourceLoader.load_threaded_request("res://ec_assets/scenes/main.tscn")
	
func calc_heat_glow():
	var r:float = RED_CURVE.sample_baked(temperature) / 255
	var g:float = GREEN_CURVE.sample_baked(temperature) / 255
	var b:float = BLUE_CURVE.sample_baked(temperature) / 255
	var a:float = DRAPER_POINT.sample_baked(temperature)
	return Color(r, g, b, a)

func save():
	config.load(path)
	config.set_value("Audio", "music_volume", music_volume)
	config.set_value("Audio", "sfx_volume", sfx_volume)
	config.set_value("Gameplay", "earth_exploded", earth_exploded)
	config.set_value("Gameplay", "fusion_threshold", fusion_threshold)
	config.set_value("Gameplay", "poof", poof)
	config.set_value("Gameplay", "t_speed", t_speed)
	config.set_value("Gameplay", "explosions", explosions)
	config.set_value("Gameplay", "opaquewalls", opaquewalls)
	config.set_value("Gameplay", "catto_ai", catto_ai)
	config.set_value("Gameplay", "catto_rotat", catto_rotat)
	config.set_value("Gameplay", "tutorialpressed", tutorial)
	config.set_value("Gameplay", "endable_world", endable_world)
	config.set_value("Gameplay", "weak_ray_instant", weak_ray_instant)
	config.set_value("Gameplay", "weakforce", weakforce)
	config.set_value("Gameplay", "box_x", box_x)
	config.set_value("Gameplay", "box_y", box_y)
	config.set_value("Video", "left_click_drag", lcdrag)
	config.set_value("Video", "hudscale", hudscale)
	config.set_value("Video", "hud_transparency", hudparency)
	config.set_value("Video", "lowperf", lowperf)
	config.set_value("Video", "frameskip", frameskip)
	config.set_value("Video", "language", language)
	config.set_value("Video", "vibrate", vibrate)
	config.set_value("Debug", "d_verbose_cattos", d_verbose_cattos)
	config.set_value("Debug", "d_verbose_particles", d_verbose_particles)
	config.save(path)
	
func load_cfg():
	config.load(path)
	music_volume = config.get_value("Audio", "music_volume", 1.0)
	sfx_volume = config.get_value("Audio", "sfx_volume", 1.0)
	earth_exploded = config.get_value("Gameplay", "earth_exploded", false)
	fusion_threshold = config.get_value("Gameplay", "fusion_threshold", 1.0)
	poof = config.get_value("Gameplay", "poof", true)
	t_speed = config.get_value("Gameplay", "t_speed", 1.0)
	explosions = config.get_value("Gameplay", "explosions", true)
	opaquewalls = config.get_value("Gameplay", "opaquewalls", false)
	catto_ai = config.get_value("Gameplay", "catto_ai", true)
	catto_rotat = config.get_value("Gameplay", "catto_rotat", true)
	tutorial = config.get_value("Gameplay", "tutorialpressed", true)
	endable_world = config.get_value("Gameplay", "endable_world", true)
	weak_ray_instant = config.get_value("Gameplay", "weak_ray_instant", false)
	weakforce = config.get_value("Gameplay", "weakforce", true)
	box_x = config.get_value("Gameplay", "box_x", 2500.0)
	box_y = config.get_value("Gameplay", "box_y", 0.0)
	lcdrag = config.get_value("Video", "left_click_drag", false)
	hudscale = config.get_value("Video", "hudscale", 1.0)
	hudparency = config.get_value("Video", "hud_transparency", 1.0)
	lowperf = config.get_value("Video", "lowperf", false)
	frameskip = config.get_value("Video", "frameskip", false)
	language = config.get_value("Video", "language", 0)
	vibrate = config.get_value("Video", "vibrate", false)
	d_verbose_cattos = config.get_value("Debug", "d_verbose_cattos", true)
	d_verbose_particles = config.get_value("Debug", "d_verbose_particles", true)

func update_lang():
	match language:
		0: TranslationServer.set_locale(str(OS.get_locale()))
		1: TranslationServer.set_locale("en")
		2: TranslationServer.set_locale("ru")
		3: TranslationServer.set_locale("zh_TW")
		4: TranslationServer.set_locale("fr")
		5: TranslationServer.set_locale("id")
		6: TranslationServer.set_locale("es")
		7: TranslationServer.set_locale("pl")
		8: TranslationServer.set_locale("toki")
		9: TranslationServer.set_locale("vi")

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save()
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Fullscreen"):
		var winmode := DisplayServer.window_get_mode()
		var is_window: bool = winmode != DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if is_window else DisplayServer.WINDOW_MODE_WINDOWED)
