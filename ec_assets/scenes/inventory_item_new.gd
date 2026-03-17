class_name element_catto_inv_item extends Button

var item:String = ""
var sel_name:String = ""
@export_multiline var sel_desc:String = ""
static var atomic_num:int = 0

func _ready() -> void:
	sel_name = name.capitalize()
	item = name

func _on_mouse_entered() -> void:
	glob.inv_selected = self

func _on_mouse_exited() -> void:
	glob.inv_selected = null

func _pressed() -> void:
	glob.spawning = item
	glob.inv_open = false 

func _input(event: InputEvent) -> void:
	var input:InputEvent = event
	if input is InputEventMouseButton:
		if input.is_released():
			match input.button_index:
				MOUSE_BUTTON_LEFT:
					if glob.spawning == item:
						spawn_item(item)
						glob.spawning = null

func spawn_item(type:String):
	match type:
		"proton": spawn_catto(1,0,0)
		"neutron": spawn_particle("neutron")
		"electron": spawn_particle("electron")
		"purrcent": spawn_object("purrcent")
		"bungy": spawn_object("bungy")
		"compound_catto": spawn_object("compound_catto")
		"up quark": spawn_particle("up quark")
		"down quark": spawn_particle("down quark")
		"neutrino": spawn_particle("neutrino")
		"antineutrino": spawn_particle("antineutrino")
		"positron": spawn_particle("positron")
		"square": spawn_shape("square")
		_:
			if glob.spawn_nucleus: 
				spawn_catto(get_index(), get_index(),0)
			else: 
				spawn_catto(get_index(), get_index(),get_index())
	glob.spawning = null

func spawn_object(obj):
	var scene = load("res://ec_assets/objects/"+obj+".tscn")
	var instance = scene.instantiate()
	instance.global_position = $"../../../../../spawning".global_position
	get_tree().current_scene.add_child.call_deferred(instance)

func spawn_particle(type):
	var scene = load("res://ec_assets/objects/particle.tscn")
	var instance = scene.instantiate()
	instance.global_position = $"../../../../../spawning".global_position
	instance.type = type
	get_tree().current_scene.add_child.call_deferred(instance)

func spawn_catto(p,n,e):
	var scene = load("res://ec_assets/objects/element_catto.tscn")
	var instance = scene.instantiate()
	instance.global_position = $"../../../../../spawning".global_position
	instance.protons = p
	instance.neutrons = n
	instance.electrons = e
	if instance.protons == 0 and glob.spawn_nucleus == false: instance.electrons = 1
	if instance.protons == 1: instance.neutrons = 0
	instance.player_spawned = true
	get_tree().current_scene.add_child.call_deferred(instance)

func spawn_shape(t):
	var instance:Shape = load("res://ec_assets/objects/shapes/"+ t + ".tscn").instantiate()
	instance.global_position = $"../../../../../spawning".global_position
	get_tree().current_scene.add_child.call_deferred(instance)
