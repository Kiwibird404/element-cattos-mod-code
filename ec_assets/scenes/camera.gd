extends Camera2D

var spawn_sel = 0

var presets = ["None","Standard","The Moon","Deep Space","Sun Core"]
var preset = 0

# Control Nodes
@onready var h_tools = $HUD/main/tools
@onready var h_preset = $HUD/main/preset
@onready var h_gameplay = $HUD/main/gameplay
@onready var h_sliders = $HUD/main/sliders
@onready var h_center = $HUD/main/center
@onready var h_pause = $HUD/pause
@onready var h_reset = $HUD/main/reset

# Control Sliders
@onready var v_rateslider = $HUD/main/sliders/rateslider
@onready var v_tempslider = $HUD/main/sliders/tempslider
@onready var v_presslider = $HUD/main/sliders/presslider
@onready var v_gravslider = $HUD/main/sliders/gravslider

# Label Nodes
@onready var l_tooldesc = $HUD/main/tools/hammer/desc
@onready var l_gameplaydesc = $HUD/main/gameplay/pause/desc
@onready var l_rate = $HUD/main/sliders/rateslider/rate
@onready var l_temp = $HUD/main/sliders/tempslider/temp
@onready var l_pressure = $HUD/main/sliders/presslider/pres
@onready var l_gravity = $HUD/main/sliders/gravslider/grav
@onready var l_cattocount = $HUD/main/gameplay/elementpicker/cattocount
@onready var l_particlecount = $HUD/main/gameplay/elementpicker/particlecount


var touches:Dictionary[int, Vector2] = {} # : {int: Vec2}
func _unhandled_input(event):
	if event is InputEventMouseMotion and (((Input.is_action_pressed("mmb") or Input.is_action_pressed("rmb")) and !glob.pause) or (Input.is_action_pressed("lmb") and !glob.dragging and !glob.tool and glob.lcdrag == true and !glob.pause)):
		position.x -= event.relative.x/zoom.x
		position.y -= event.relative.y/zoom.x
		
func _input(event):
	if event is InputEventScreenTouch:
		if event.pressed:
			touches[event.index] = event.position
			if not touches.is_empty():
				glob.dragging = false
				for catto in get_tree().current_scene.find_child("catto").get_children():
					catto.dragged = false
					if catto.find_child("model"):
						catto.find_child("model").find_child("anim").play("idle")
		else:
			touches.erase(event.index)
	if (event is InputEventScreenDrag and not glob.dragging and not glob.inv_open and not glob.pause and not glob.tool):
		if touches.size() > 1:
			var mean = Vector2.ZERO
			for p in touches.values():
				mean += p
				mean /= touches.size()
			var tdist = 0.0
			for p in touches.values():
				tdist += (mean - p).length()
			var newtdist = 0.0
			for i in touches.keys():
				if i == event.index:
					newtdist += (mean - event.position).length()
				else: newtdist += (mean - touches[i]).length()
			zoom *= newtdist / tdist
			if zoom.x < 0.1: zoom = 0.1 * Vector2.ONE
			if zoom.x > 10: zoom = 10 * Vector2.ONE
		position -= event.relative / zoom.x / touches.size()
	if event is InputEventScreenDrag: touches[event.index] = event.position

# Called when the node enters the scene tree for the first time.
func _ready():
	glob.camera = self
	v_presslider.value = glob.pressure
	v_gravslider.value = glob.gravity/9.81
	# transparent test
	#get_tree().get_root().set_transparent_background(true)
	#DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_TRANSPARENT, true, 0)

func spawn_electron_toy():
	var electron_toy = load("res://ec_assets/objects/particle_ball.tscn")
	var toy_instance = electron_toy.instantiate()
	toy_instance.position = get_global_mouse_position()
	add_sibling.call_deferred(toy_instance)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("wheelup") and zoom.x < 10 and !glob.pause: zoom *= 1.1
	if Input.is_action_just_pressed("wheeldown") and zoom.x > 0.1 and !glob.pause: zoom /= 1.1
	
	# Debug Camera Information
	debug.caminfo = str(position) + " " + str(zoom) + " " + str(glob.tool)
	
	get_tree().paused = glob.pause
	
	# Scale HUD
	h_tools.scale = (Vector2.ONE*2) * glob.hudscale
	h_preset.scale = (Vector2.ONE) * glob.hudscale
	h_center.scale = (Vector2.ONE*2) * glob.hudscale
	h_gameplay.scale = (Vector2.ONE*2) * glob.hudscale
	h_sliders.scale = Vector2(1.75,1.75) * glob.hudscale
	h_reset.scale = (Vector2.ONE) * glob.hudscale
	
	# HUD Transparency
	h_tools.modulate = Color(1,1,1,glob.hudparency)
	h_preset.modulate = Color(1,1,1,glob.hudparency)
	h_sliders.modulate = Color(1,1,1,glob.hudparency)
	h_center.modulate = Color(1,1,1,glob.hudparency)
	h_gameplay.modulate = Color(1,1,1,glob.hudparency)
	h_reset.modulate = Color(1,1,1,glob.hudparency)
	
	# Slider Labels
	l_rate.text = tr("SLIDER_TIMERATE") + ": " + str(glob.rate)
	if glob.temperature < 100000:
		l_temp.text = "T=" + str(snapped(glob.temperature,0.01)) + "°K (" + str(snapped(glob.temperature-273.15,0.01)) + "°C)"
	else:
		l_temp.text = "T=1e" + str(snapped(glob.t_power+2.5,0.1)) + "K"
	l_pressure.text = tr("SLIDER_AIRPRESSURE") + ": " + str(snapped(glob.pressure,0.01)) + " bar"
	l_gravity.text = tr("SLIDER_GRAVITY") + ": " + str(snapped(glob.gravity/9.81,0.01)) + "g"
	
	# Catto and Particle Count
	l_cattocount.text = str(glob.cattos)
	l_particlecount.text = str(glob.particles)
	
	# Temp slider acts as a joystick some thing??
	if not Input.is_action_pressed("lmb"): v_tempslider.value = 0
	glob.t_power += v_tempslider.value * delta / 200.0 * glob.t_speed
	glob.temperature = 293.15*pow(10,glob.t_power)
	
	# Show/Hide Inventory
	if Input.is_action_just_pressed("space") and !glob.pause:
		glob.inv_open = !glob.inv_open
		if !glob.inv_open:
			$HUD/AnimationPlayer.play("invclose")
		else:
			$HUD/AnimationPlayer.play("invopen")
	
	# Spawn from the cursors position
	$spawning.global_position = get_global_mouse_position()
	$spawning.visible = glob.spawning != null
	
	# Hide HUD if the inventory is open
	h_tools.visible = !glob.inv_open and !glob.pause
	h_preset.visible = !glob.inv_open and !glob.pause
	h_gameplay.visible = !glob.inv_open and !glob.pause
	h_sliders.visible = !glob.inv_open and !glob.pause
	h_reset.visible = !glob.inv_open and !glob.pause
	
	# Tool Graphics, act on the cursors position
	$tool.global_position = get_global_mouse_position()
	$tool.visible = glob.tool != 0
	$tool/hammer.visible = glob.tool == 1
	$tool/tweezers.visible = glob.tool == 2
	$tool/emagnet.visible = glob.tool == 3
	$tool/lightbulb.visible = glob.tool == 4
	$tool/weakray.visible = glob.tool == 5
	$tool/cloner.visible = glob.tool == 6
	$tool/blackhole.visible = glob.tool == 7
	$tool/ball.visible = glob.tool == 9
	if Input.is_action_just_pressed("lmb"): 
		$tool/anim.play("RESET")
		$tool/anim.play("use")
		if glob.tool == 1: $tool/hammernoise.play()
		if glob.tool == 4: spawn_particle("photon")
		if glob.tool == 9: spawn_electron_toy()
	if Input.is_action_just_pressed("rmb"): glob.tool = 0
	
	$HUD/pause.visible = glob.pause
	
func _on_rateslider_value_changed(value):
	glob.rate = pow(10,value)
func _on_presslider_value_changed(value):
	if value == -3: glob.pressure = 0
	else:glob.pressure = pow(10,value)
func _on_gravslider_value_changed(value):
	glob.gravity = value*9.81

func _on_hammer_pressed():
	if glob.tool == 1: glob.tool = 0
	else: glob.tool = 1
func _on_tweezers_pressed():
	if glob.tool == 2: glob.tool = 0
	else: glob.tool = 2
func _on_emagnet_pressed():
	if glob.tool == 3: glob.tool = 0
	else: glob.tool = 3
func _on_flashlight_pressed():
	if glob.tool == 4: glob.tool = 0
	else: glob.tool = 4
func _on_weakray_pressed():
	if glob.tool == 5: glob.tool = 0
	else: glob.tool = 5
func _on_clone_pressed():
	if glob.tool == 6: glob.tool = 0
	else: glob.tool = 6
func _on_blackhole_pressed():
	if glob.tool == 7: glob.tool = 0
	else: glob.tool = 7
func _on_pet_pressed():
	if glob.tool == 8: glob.tool = 0
	else: glob.tool = 8
func _on_electron_toy_pressed():
	if glob.tool == 9: glob.tool = 0
	else: glob.tool = 9

func _on_elementpicker_pressed():
	$HUD/AnimationPlayer.play("invopen")
	glob.inv_open = true
	
func _on_pause_pressed(): # pause button
	glob.pause = !glob.pause
	get_tree().paused = glob.pause
	$HUD/pause/settings/hudanims.play("instantopen")
func _on_reset_button_pressed(): # reset button
	$HUD/anim/fadein.play("fadein")
	
func _on_clear_all_pressed(): # reset button
	#$HUD/anim/fadein.play("fadein")
	pass

func _on_fadein_finished(_anim_name: StringName):
	get_tree().reload_current_scene()
	preset = 1
	glob.t_power = 0
	glob.pressure = 1
	glob.gravity = 9.81
	v_presslider.value = glob.pressure
	v_gravslider.value = glob.gravity/9.81
func _on_anim_animation_finished(_anim_name):
	$tool/anim.play("idle")

func _on_preset_item_selected(index):
	preset = index
	match preset:
		0:
			$"../walls/opaque".self_modulate = Color(0.62,0.62,0.62,1)
			$"../walls/Parallax2D/opaque".self_modulate = Color(0.62,0.62,0.62,1)
		1:
			glob.t_power = 0
			glob.pressure = 1
			glob.gravity = 9.81
			$"../walls/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
			$"../walls/Parallax2D/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
		2:
			glob.t_power = 0
			glob.pressure = 0
			glob.gravity = 1.62
			$"../walls/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
			$"../walls/Parallax2D/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
		3:
			glob.t_power = -2.03
			glob.pressure = 0
			glob.gravity = 0
			$"../walls/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
			$"../walls/Parallax2D/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
		4:
			glob.t_power = 4.72880975389
			glob.pressure = 265000000000
			glob.gravity = 2331392665.08869
			$"../walls/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
			$"../walls/Parallax2D/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
		6:
			glob.t_power = 0
			glob.pressure = 1
			glob.gravity = 9.81 
			$"../walls/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
			$"../walls/Parallax2D/opaque".self_modulate = Color(0.62,0.62,0.62,0.15)
	
	v_presslider.value = glob.pressure
	v_gravslider.value = glob.gravity/9.81

func _on_reset_pressed():
	match preset:
		1:
			glob.t_power = 0
			glob.pressure = 1
			glob.gravity = 9.81
		2:
			glob.t_power = 0
			glob.pressure = 0
			glob.gravity = 1.62
		3:
			glob.t_power = -2.03
			glob.pressure = 0
			glob.gravity = 0
		4:
			glob.t_power = 4.72880975389
			glob.pressure = 265000000000
			glob.gravity = 2331392665.08869
	
	v_presslider.value = glob.pressure
	v_gravslider.value = glob.gravity/9.81

func _on_button_hover():
	l_tooldesc.show()
func _on_button_unhover():
	l_tooldesc.hide()

func _on_hammer_mouse_entered():
	l_tooldesc.text = tr("TOOL_HAMMER") + "\n" + tr("TOOL_HAMMER_DESC")
func _on_tweezers_mouse_entered():
	l_tooldesc.text = tr("TOOL_TWEEZERS") + "\n" + tr("TOOL_TWEEZERS_DESC")
func _on_emagnet_mouse_entered():
	l_tooldesc.text = tr("TOOL_EMAGNET") + "\n" + tr("TOOL_EMAGNET_DESC")
func _on_flashlight_mouse_entered():
	l_tooldesc.text = tr("TOOL_FLASHLIGHT") + "\n" + tr("TOOL_FLASHLIGHT_DESC")
func _on_weakray_mouse_entered():
	l_tooldesc.text = tr("TOOL_WEAKRAY") + "\n" + tr("TOOL_WEAKRAY_DESC")
func _on_clone_mouse_entered():
	l_tooldesc.text = tr("TOOL_CLONE") + "\n" + tr("TOOL_CLONE_DESC")
func _on_blackhole_mouse_entered():
	l_tooldesc.text = tr("TOOL_BLACKHOLE") + "\n" + tr("TOOL_BLACKHOLE_DESC")
func _on_pet_mouse_entered():
	l_tooldesc.text = tr("TOOL_PET") + "\n" + tr("TOOL_PET_DESC")
func _on_electrontoy_mouse_entered():
	l_tooldesc.text = tr("TOOL_ELECTRONTOY") + "\n" + tr("TOOL_ELECTRONTOY_DESC")

func _on_quit_pressed():
	$HUD/anim/fadequit.play("fadein")
	
func _on_fadequit_finished(_anim_name: StringName):
	get_tree().paused = false
	glob.pause = false
	glob.inv_open = false
	glob.save()
	get_tree().change_scene_to_file("res://ec_assets/scenes/menu.tscn")

func _on_pause_mouse_entered():
	l_gameplaydesc.show()
	l_gameplaydesc.text = tr("GPLAY_PAUSE") + "\n" + tr("GPLAY_PAUSE_DESC")
func _on_pause_mouse_exited():
	l_gameplaydesc.hide()
func _on_reset_button_mouse_entered():
	l_gameplaydesc.show()
	l_gameplaydesc.text = tr("GPLAY_RESET") + "\n" + tr("GPLAY_RESET_DESC")
func _on_reset_button_mouse_exited():
	l_gameplaydesc.hide()
func _on_clear_all_mouse_entered():
	l_gameplaydesc.show()
	l_gameplaydesc.text = tr("GPLAY_CLEARALL") + "\n" + tr("GPLAY_CLEARALL_DESC")
func _on_clear_all_mouse_exited():
	l_gameplaydesc.hide()
func _on_help_mouse_entered():
	l_gameplaydesc.show()
	l_gameplaydesc.text = tr("GPLAY_HELP") + "\n" + tr("GPLAY_HELP_DESC")
func _on_help_mouse_exited():
	l_gameplaydesc.hide()
func _on_elementpicker_mouse_entered():
	l_gameplaydesc.show()
	l_gameplaydesc.text = tr("GPLAY_PURRTABLE") + "\n" + tr("GPLAY_PURRTABLE_DESC")
func _on_elementpicker_mouse_exited():
	l_gameplaydesc.hide()
	
func _on_back_pressed():
	get_tree().paused = false
	glob.pause = false
	glob.save()

func _on_help_pressed():
	glob.tutorial = true

func reset_conditions():
	reset_settings()
	get_node("ui/pause/settings").sync_options()
	preset = 1
	glob.t_power = 0
	glob.pressure = 1
	glob.gravity = 9.81
	v_presslider.value = glob.pressure
	v_gravslider.value = glob.gravity/9.81

func reset_settings():
	glob.explosions = true
	glob.opaquewalls = false
	glob.music_volume = 1.0
	glob.sfx_volume = 1.0
	glob.t_speed = 1.0
	glob.fusion_threshold = 1.0
	glob.poof = true
	glob.weakforce = true
	glob.endable_world = true
	glob.catto_ai = true
	glob.catto_rotat = true
	glob.hudscale = 1
	glob.hudparency = 1.0
	glob.box_x = 2500.0
	glob.box_y = 0.0

func _on_settings_reset_pressed():
	reset_settings()
	get_node("ui/pause/settings").sync_options()

func _on_opaquewalls_toggled(button_pressed):
	glob.opaquewalls = button_pressed

func spawn_particle(type):
	var scene = load("res://ec_assets/objects/particle.tscn")
	var instance = scene.instantiate()
	instance.type = type
	instance.position = get_global_mouse_position()
	add_sibling(instance)
