extends Node2D

var base_vol = 0
var volume_db = 0
var factnum = randi_range(1,22)

# Credits
const c_music = "Oberorka, Kevin Macleod"
const c_prog = "Oberorka, Mups, TehAwesomestKitteh"
const c_progcontrib = "Unexian, Flamebit"
const c_spritework = "Oberorka, SciphonPylon, Velcrow101, Mobropro, CiaaiK, Shard, ir1sh, truserwav, wk, nostuyx, Inky, capitanerge"

var about_text = tr("ABOUT_DESC")
var about_string = about_text % \
# Authors :b
["[color=Turquoise]Lily P. Irie[/color]", "[color=#d684ff]Mups/Akky Yuyu[/color]",\
# Community Links
"[color=orange][wave amp=25.0 freq=2.0 connected=1][url=https://www.tumblr.com/elementcattos]@elementcattos[/url][/wave][/color]",\
"[color=yellow][wave amp=25.0 freq=2.0 connected=1][url=https://www.tumblr.com/elementcattium]@elementcattium[/url][/wave][/color]",\
"[color=#5539CC][wave amp=25.0 freq=2.0 connected=1][url=https://discord.gg/ZzneczS6Ec]https://discord.gg/ZzneczS6Ec[/url][/wave][/color]",\
"[color=red][wave amp=25.0 freq=2.0 connected=1][url=https://www.youtube.com/@ElementCattos]@ElementCattos[/url][/wave][/color]",\
"[color=#cc07db][wave amp=25.0 freq=2.0 connected=1][url=https://www.instagram.com/elementcattos]@elementcattos[/url][/wave][/color]",\
"[rainbow freq=0.3 sat=1 val=0.8 speed=1.0][wave amp=25.0 freq=2.0 connected=1][url=https://elementcattos.miraheze.org/]https://elementcattos.miraheze.org/[/url][/wave][/rainbow]",\
# Source Code cuz I like open source :3
"[rainbow freq=0.3 sat=1 val=0.8 speed=1.0][wave amp=25.0 freq=2.0 connected=1][url=https://git.gay/mupsie/ecatto-decomp.git]https://git.gay/mupsie/ecatto-decomp[/url][/wave][/rainbow]",\
"[color=turquoise][wave amp=25.0 freq=2.0 connected=1][url=https://github.com/MarGar12/ecatto-decomp]https://github.com/MarGar12/ecatto-decomp[/url][/wave][/color]"\
]



# Called when the node enters the scene tree for the first time.
func _ready():
	debug.caminfo = ""
	base_vol = volume_db
	$music.volume_db = base_vol - (1-glob.music_volume)**4 * 80
	#var bob = randi_range(0,1)
	var bob2 = randi_range(1,3)
	#if bob == 1:
		#$anim.play("bob2")
		#$bg2.modulate = Color(255.014, 255.014, 255.014, 0.647)
	match bob2:
		1:
			$earth_fk.hide()
			$space.hide()
			$moon.show()
			$HUD/cattos/particles.hide()
		2:
			$HUD/main/logo/version.set("theme_override_colors/font_color", Color())
			$HUD/main/vertcontainer/play.set("theme_override_colors/font_color", Color())
			$HUD/main/vertcontainer/decompcredits.set("theme_override_colors/font_color", Color())
			$HUD/main/vertcontainer/settings.set("theme_override_colors/font_color", Color())
			$HUD/main/vertcontainer/credits.set("theme_override_colors/font_color", Color())
			$HUD/main/vertcontainer/quit.set("theme_override_colors/font_color", Color())
			$earth_fk.show()
			$moon.hide()
			$space.hide()
			$HUD/cattos/particles.show()
			$HUD/bg2.modulate = Color(1.0, 1.0, 1.0, 0.529)
		3:
			$earth_fk.hide()
			$moon.hide()
			$space.show()
			$HUD/cattos/particles.hide()
		
	$HUD/main/version.text = str(ProjectSettings.get_setting("application/config/version"))
	if OS.is_debug_build():
		$HUD/main/version.text += " with DEBUG"
	
	if Time.get_datetime_dict_from_system().month == 12:
		$HUD/cattos/snow.show()
		$HUD/main/happy.show()
	else:
		$HUD/cattos/snow.hide()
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
	$HUD/main/logo.scale = Vector2(1.5,1.5) * glob.hudscale #(get_window().size.y/768.0)**0.5
	$HUD/cattos.scale = Vector2.ONE * glob.hudscale
	$HUD/main/vertcontainer.scale = Vector2.ONE * glob.hudscale
	$HUD/main/fact.scale = Vector2.ONE * glob.hudscale
	$HUD/main/happy.scale = Vector2.ONE * glob.hudscale
	$HUD/main/version.scale = Vector2.ONE * glob.hudscale
	
	#$snow.position.y = -get_window().size.y*0.5/scale.y
	#$snow.scale.x = get_window().size.x/1000.0
	
	$HUD/main/fact.text = "[wave amp=25.0 freq=1.0 connected=1][color=yellow]" + tr("FACTS_TITLE") + ":\n" + tr("FACT_"+str(factnum))
	
	#$earth.rotate(delta*0.05)
	$HUD/cattos/cattos1.rotate(-delta*0.2)
	$HUD/cattos/cattos2.rotate(delta*0.1)
	$HUD/cattos/cattos3.rotate(-delta*0.05)
	$HUD/cattos/cattos4.rotate(delta*0.025)
	$HUD/cattos/cattos3/lu/clock/text.text = Time.get_time_string_from_system()
	$HUD/cattos/cattos3/lu/clock/text.visible_characters = 5
	
	if $version/iris.visible == true:
		$version/iris.scale /= 1+delta*10
		$music.volume_db -= delta*20
	else:
		$music.volume_db = base_vol - (1-glob.music_volume)**4 * 80
	$hover.volume_db = base_vol - (1-glob.sfx_volume)**4 * 80
	$click.volume_db = base_vol - (1-glob.sfx_volume)**4 * 80
	if $version/iris.scale.x < 0.02: get_tree().change_scene_to_file("res://ec_assets/scenes/main.tscn")
	
	$HUD/about/text.text = str(about_string)
	
	# Made so that credits can update when the language is changed. Kinda jank but at least readable hopefully...
	$HUD/credits/text2.text =\
	"[color=green]" + tr("CREDITS_MUSIC") + "[/color]\n" + str(c_music) + "\n\n" +\
	"[color=cyan]" + tr("CREDITS_PROGRAMMING") + "[/color]\n" + str(c_prog) + "\n\n" +\
	"[color=blue]" + tr("CREDITS_PROGCONTRIBS") + "[/color]\n" + str(c_progcontrib) + "\n\n" +\
	"[color=orange]" + tr("CREDITS_SPRITEWORK") + "[/color]\n" + str(c_spritework) + "\n\n" +\
	
	"[color=purple]" + tr("CREDITS_TRANSLATORS") + "[/color]\n" +\
	"" + tr("SETTINGS_V_LANG_RU") + "\n" + "Alvy, Oberorka" + "\n\n" +\
	"" + tr("SETTINGS_V_LANG_ZH-TW") + "\n" + "hazy_forrest" + "\n\n" +\
	"" + tr("SETTINGS_V_LANG_FR") + "\n" + "Mawilite" + "\n\n" +\
	"" + tr("SETTINGS_V_LANG_ID") + "\n" + "Linerly" + "\n\n" +\
	"" + tr("SETTINGS_V_LANG_ES") + "\n" + "Rodinia, Nova" + "\n\n" +\
	"" + tr("SETTINGS_V_LANG_PL") + "\n" + "wk" +  "\n\n" +\
	"" + tr("SETTINGS_V_LANG_TOKI") + "\n" + "i rember" + "\n\n" +\
	
	"" + tr("CREDITS_FONT") + "\n" + "Chemical Formula - Mr. Media2K" + "\n\n"


func _on_play_pressed():
	$version/iris.show()
	$HUD/animations.play("zoomout")

func _on_quit_pressed():
	glob.save()
	get_tree().quit()

func _on_settings_pressed():
	$HUD/animations.play("fadeout")
	$HUD/settings/hudanims.play("fadein")

func _button_hover():
	$hover.play()
func _button_press():
	$click.play()

func _on_credits_pressed():
	$HUD/animations.play("credits_fadein")

func _on_about_pressed():
	$HUD/animations.play("about_fadein")

func _on_aboutback_pressed() -> void:
	$HUD/animations.play("about_fadeout")


func _on_creditsback_pressed() -> void:
	$HUD/animations.play("credits_fadeout")


func _on_settingsback_pressed() -> void:
	$HUD/settings/hudanims.play("fadeout")
	$HUD/animations.play("fadein")
	
func _on_text_meta_clicked(meta: Variant) -> void:
	OS.shell_open(str(meta))
