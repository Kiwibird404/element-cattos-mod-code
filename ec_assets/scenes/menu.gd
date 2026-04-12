extends Node2D

var base_vol = 0
var volume_db = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	debug.caminfo = ""
	base_vol = volume_db
	$music.volume_db = base_vol - (1-glob.music_volume)**4 * 80
	var bob = randi_range(0,1)
	var bob2 = randi_range(1,3)
	if bob == 1:
		$anim.play("bob2")
		#$bg2.modulate = Color(255.014, 255.014, 255.014, 0.647)
	if bob2 == 1:
		$earth_fk.hide()
		$space.hide()
		$moon.show()
		$particles.hide()
	if bob2 == 2:
		$logo/version.set("theme_override_colors/font_color", Color())
		$HUD/main/play.set("theme_override_colors/font_color", Color())
		$HUD/main/decompcredits.set("theme_override_colors/font_color", Color())
		$HUD/main/settings.set("theme_override_colors/font_color", Color())
		$HUD/main/credits.set("theme_override_colors/font_color", Color())
		$HUD/main/quit.set("theme_override_colors/font_color", Color())
		$earth_fk.show()
		$moon.hide()
		$space.hide()
		$particles.show()
		$bg2.modulate = Color(1.0, 1.0, 1.0, 0.529)
	if bob2 == 3:
		$earth_fk.hide()
		$moon.hide()
		$space.show()
		$particles.hide()
		
	$logo/version.text = str(ProjectSettings.get_setting("application/config/version"))
	if OS.is_debug_build():
		$logo/version.text += "\n(DEBUG Build)"
	sync_options()
	
	$HUD/main/fact.text = tr("FACTS_TITLE") + tr("FACT_"+str(randi_range(1,22)))
	
	if Time.get_datetime_dict_from_system().month == 12:
		$snow.show()
		$HUD/main/happy.show()
	else:
		$snow.hide()
		$HUD/main/happy.hide()
	
	# BG :3
	for c in range(25):
		var cloud = $earth_fk/ground3/cloud_front1/cloud1.duplicate() # dupe the frontest cloud
		cloud.visible = true
		cloud.position.x = randf_range(-15000,15000)
		cloud.position.y = randf_range(-300,-100)
		cloud.scale *= randf_range(1,2)
		cloud.flip_h = [true,false].pick_random()
		$earth_fk/ground3/cloud_front1.add_child(cloud)
		var cloud2 = $earth_fk/ground3/cloud_front2/cloud1.duplicate() # dupe back front cloud
		cloud2.visible = true
		cloud2.position.x = randf_range(-15000,15000)
		cloud2.position.y = randf_range(-300,-100)
		cloud2.scale *= randf_range(1,2)
		cloud2.flip_h = [true,false].pick_random()
		$earth_fk/ground3/cloud_front2.add_child(cloud2)
		var cloud3 = $earth_fk/ground3/cloud_front3/cloud1.duplicate() # dupe most back front cloud
		cloud3.visible = true
		cloud3.position.x = randf_range(-15000,15000)
		cloud3.position.y = randf_range(-400,-200)
		cloud3.scale *= randf_range(0,1.5)
		cloud3.flip_h = [true,false].pick_random()
		$earth_fk/ground3/cloud_front3.add_child(cloud3)
	for c in range(38): # dupe back clouds
		var cloud = $earth_fk/cloud_back/cloud1.duplicate()
		cloud.visible = true
		cloud.position.x = randf_range(-30000,30000)
		cloud.position.y = randf_range(-150,-50)
		cloud.scale *= randf_range(0.1,1)
		cloud.flip_h = [true,false].pick_random()
		$earth_fk/cloud_back.add_child(cloud)
	for c in range(15): # mountain dupesw
		var mountain = $earth_fk/mountains/mount.duplicate() # back mountains
		mountain.visible = true
		mountain.position.x = randf_range(-10500,15000)
		mountain.scale *= randf_range(0.5,1.5)
		mountain.flip_h = [true,false].pick_random()
		$earth_fk/mountains.add_child(mountain)
		var mountain2 = $earth_fk/mountains2/mount.duplicate() # front mountains
		mountain2.visible = true
		mountain2.position.x = randf_range(-10500,10500)
		mountain2.scale *= randf_range(0.5,1.5)
		mountain2.flip_h = [true,false].pick_random()
		$earth_fk/mountains2.add_child(mountain2)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	scale = Vector2.ONE * (get_window().size.y/648.0)**0.5
	
	$snow.position.y = -get_window().size.y*0.5/scale.y
	$snow.scale.x = get_window().size.x/1000.0
	
	$earth.rotate(delta*0.05)
	$cattos1.rotate(-delta*0.2)
	$cattos2.rotate(delta*0.1)
	$cattos3.rotate(-delta*0.05)
	$cattos4.rotate(delta*0.025)
	$cattos3/lu/clock/text.text = Time.get_time_string_from_system()
	$cattos3/lu/clock/text.visible_characters = 5
	
	if $version/iris.visible == true:
		$version/iris.scale /= 1+delta*10
		$music.volume_db -= delta*20
	else:
		$music.volume_db = base_vol - (1-glob.music_volume)**4 * 80
	$hover.volume_db = base_vol - (1-glob.sfx_volume)**4 * 80
	$click.volume_db = base_vol - (1-glob.sfx_volume)**4 * 80
	if $version/iris.scale.x < 0.02: get_tree().change_scene_to_file("res://ec_assets/scenes/loading.tscn")
	
	# Update Settings Slider Values
	if glob.fusion_threshold < 3:
		$HUD/settings/tab/Gameplay/Vert/fusethres/value.text = "Fusion Threshold: " + str(glob.fusion_threshold)
	else:
		$HUD/settings/tab/Gameplay/Vert/fusethres/value.text = "No Fusion"
	$HUD/settings/tab/Audio/Vert/mvol/value.text = "Music Volume: " + str(glob.music_volume * 100).pad_decimals(0) + "%"
	$HUD/settings/tab/Audio/Vert/svol/value.text = "Sound Volume: " + str(glob.sfx_volume * 100).pad_decimals(0) + "%"
	$HUD/settings/tab/Gameplay/Vert/temp/value.text = "Temperature Slider Speed: " + str(glob.t_speed)
	$HUD/settings/tab/Gameplay/Vert/endworld.disabled = !glob.earth_exploded
	$HUD/settings/tab/Video/Vert/hudtrans/value.text = "HUD Transparency: " + str(glob.hudparency * 100).pad_decimals(0) + "%"
	if glob.box_x != 10000.1 and glob.box_y != 10000.1:
		$HUD/settings/tab/Gameplay/Vert/box_x/value.text = "Box Size: (W:" + str(glob.box_x) + ",H:" + str(glob.box_y).pad_decimals(1) + ")"
	elif glob.box_x != 10000.1 and glob.box_y == 10000.1:
		$HUD/settings/tab/Gameplay/Vert/box_x/value.text = "Box Size:(W:" + str(glob.box_x) + ",None)"
	elif glob.box_x == 10000.1 and glob.box_y != 10000.1:
		$HUD/settings/tab/Gameplay/Vert/box_x/value.text = "Box Size:(None,H:" + str(glob.box_y).pad_decimals(1) + ")"
	else:
		$HUD/settings/tab/Gameplay/Vert/box_x/value.text = "Only Floor Collision"
	
	if Input.is_action_just_pressed("esc") and not $main.visible:
		$click.play()
		_on_back_pressed()

func _on_play_pressed():
	$version/iris.show()

func _on_quit_pressed():
	glob.save()
	get_tree().quit()

func _on_settings_pressed():
	$HUD/main.hide()
	$HUD/settings.show()
	sync_options()
	#$logo.hide()

func _on_back_pressed():
	$HUD/settings.hide()
	$HUD/credits.hide()
	$HUD/about.hide()
	$HUD/main.show()
	$logo.show()
	sync_options()
	glob.save()

func _button_hover():
	$hover.play()
func _button_press():
	$click.play()

func _on_credits_pressed():
	$HUD/main.hide()
	$HUD/credits.show()
	#$logo.hide()

func _on_decompcredits_pressed():
	$HUD/main.hide()
	#$logo.hide()
	$HUD/about.show()


func _on_text_meta_clicked(meta: Variant) -> void:
	OS.shell_open(str(meta))

#settings
func _on_explode_toggled(button_pressed):
	glob.explosions = button_pressed

func _on_opaque_toggled(button_pressed):
	glob.opaquewalls = button_pressed

func _on_poof_toggled(button_pressed):
	glob.poof = button_pressed

func _on_weak_toggled(button_pressed):
	glob.weakforce = button_pressed

func _on_ai_toggled(button_pressed):
	glob.catto_ai = button_pressed

func _on_rotate_toggled(button_pressed):
	glob.catto_rotat = button_pressed

func _on_drag_toggled(button_pressed):
	glob.lcdrag = button_pressed

func _on_endworld_toggled(button_pressed):
	glob.endable_world = button_pressed
	
func _on_weakray_instant_pressed(button_pressed):
	glob.weak_ray_instant = button_pressed
	
func _on_fusethres_value_changed(value):
	glob.fusion_threshold = value

func _on_temp_value_changed(value):
	glob.t_speed = value

func _on_scale_toggled(button_pressed):
	glob.hudscaling = button_pressed

func _on_svol_value_changed(value):
	glob.sfx_volume = value

func _on_mvol_value_changed(value):
	glob.music_volume = value
	
func _on_hudtrans_value_changed(value):
	glob.hudparency = value
	
func _on_box_x_value_changed(value):
	glob.box_x = value

func _on_box_y_value_changed(value):
	glob.box_y = value

func _on_lowperf_toggled(button_pressed):
	glob.lowperf = button_pressed
	if glob.lowperf == true:
		Engine.physics_ticks_per_second = 15
	else:
		Engine.physics_ticks_per_second = 60
		
func _on_frameskip_toggled(button_pressed):
	glob.frameskip = button_pressed
	if glob.frameskip == true:
		Engine.max_physics_steps_per_frame = 8
	else:
		Engine.max_physics_steps_per_frame = 1
	
func sync_options():
	$HUD/settings/tab/Gameplay/Vert/explode.button_pressed = glob.explosions
	$HUD/settings/tab/Gameplay/Vert/opaque.button_pressed = glob.opaquewalls
	$HUD/settings/tab/Gameplay/Vert/poof.button_pressed = glob.poof
	$HUD/settings/tab/Gameplay/Vert/weak.button_pressed = glob.weakforce
	$HUD/settings/tab/Gameplay/Vert/ai.button_pressed =  glob.catto_ai
	$HUD/settings/tab/Gameplay/Vert/rotate.button_pressed = glob.catto_rotat
	$HUD/settings/tab/Gameplay/Vert/drag.button_pressed = glob.lcdrag
	$HUD/settings/tab/Video/Vert/scale.button_pressed = glob.hudscaling
	$HUD/settings/tab/Gameplay/Vert/fusethres.value = glob.fusion_threshold
	$HUD/settings/tab/Gameplay/Vert/temp.value = glob.t_speed
	$HUD/settings/tab/Audio/Vert/svol.value = glob.sfx_volume
	$HUD/settings/tab/Audio/Vert/mvol.value = glob.music_volume
	$HUD/settings/tab/Gameplay/Vert/endworld.button_pressed = glob.endable_world
	$HUD/settings/tab/Gameplay/Vert/ray.button_pressed = glob.weak_ray_instant
	$HUD/settings/tab/Video/Vert/hudtrans.value = glob.hudparency
	$HUD/settings/tab/Gameplay/Vert/box_x.value = glob.box_x
	$HUD/settings/tab/Gameplay/Vert/box_y.value = glob.box_y
	$HUD/settings/tab/Video/Vert/lowperf.button_pressed = glob.lowperf
	$HUD/settings/tab/Video/Vert/frameskip.button_pressed = glob.frameskip
	
