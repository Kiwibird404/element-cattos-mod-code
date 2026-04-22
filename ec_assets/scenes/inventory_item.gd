class_name element_catto_inv_item extends Button

var item:String = ""
var sel_name:String = ""
@export_multiline var sel_desc:String = ""
@export var idiot_text:String = "idiot"
@export_multiline var idiot_desc:String = "idiot"
var idiot:bool = false

func _ready() -> void:
	sel_name = name
	item = name
	
func _process(_delta):
	# Translate name of element by index number
	if get_index() < 119:
		sel_name = tr("ELEMENT_"+str(get_index()))
	# Translate misc items manually ;-;
	match name:
		"proton": sel_name = tr("INV_PROTON")
		"neutron": sel_name = tr("INV_NEUTRON")
		"electron": sel_name = tr("INV_ELECTRON")
		"purrcent": sel_name = tr("INV_PURRCENT")
		"bungy": sel_name = tr("INV_BUNGY")
		"water": sel_name = tr("COMPOUND_H2O")
		"up_quark": sel_name = tr("ELEM_UPQUARK")
		"down_quark": sel_name = tr("ELEM_DOWNQUARK")
		"neutrino": sel_name = tr("ELEM_NEUTRINO")
		"antineutrino": sel_name = tr("ELEM_ANTINEUTRINO")
		"positron": sel_name = tr("ELEM_POSITRON")
		"square": sel_name = tr("INV_BOX")

func _on_mouse_entered() -> void:
	idiot = (randi_range(1, 1000) == 1)
	glob.inv_selected = self

func _on_mouse_exited() -> void:
	glob.inv_selected = null

func _pressed() -> void:
	glob.spawning = item
	#glob.inv_open = false 
	
func _input(event: InputEvent) -> void:
	var input:InputEvent = event
	if input is InputEventMouseButton:
		$"../..".modulate = Color(1.0, 1.0, 1.0, 0.255)
		if input.is_released():
			$"../..".modulate = Color(1.0, 1.0, 1.0, 1.0)
			match input.button_index:
				MOUSE_BUTTON_LEFT:
					if glob.spawning == item:
						spawn_item(item)
						glob.spawning = null
						

func spawn_item(type:String):
	match type:
		"proton": spawn_catto(1,0,0)
		"neutron", "electron", "neutrino", "antineutrino", "positron": spawn_particle(type)
		"purrcent", "bungy": spawn_object(item)
		"water": spawn_object("compound_catto")
		"up_quark": spawn_particle("up quark")
		"down_quark": spawn_particle("down quark")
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
	instance.global_position = $"../../../../../../spawning".global_position
	get_tree().current_scene.add_child.call_deferred(instance)

func spawn_particle(type):
	var scene = load("res://ec_assets/objects/particle.tscn")
	var instance = scene.instantiate()
	instance.global_position = $"../../../../../../spawning".global_position
	instance.type = type
	get_tree().current_scene.add_child.call_deferred(instance)

func spawn_catto(p,n,e):
	var scene = load("res://ec_assets/objects/element_catto.tscn")
	var instance = scene.instantiate()
	instance.global_position = $"../../../../../../spawning".global_position
	instance.protons = p
	instance.neutrons = n
	instance.electrons = e
	if instance.protons == 0 and glob.spawn_nucleus == false: instance.electrons = 1
	if instance.protons == 1: instance.neutrons = 0
	instance.player_spawned = true
	get_tree().current_scene.add_child.call_deferred(instance)

func spawn_shape(t):
	var instance:Shape = load("res://ec_assets/objects/shapes/"+ t + ".tscn").instantiate()
	instance.global_position = $"../../../../../../spawning".global_position
	get_tree().current_scene.add_child.call_deferred(instance)
