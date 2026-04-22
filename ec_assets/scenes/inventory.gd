extends Node2D  

var sel_name = ""
var sel_desc = ""
var descontop = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	#$inventory_main/proton.unlocked = true
	#$inventory_main/neutron.unlocked = true
	#$inventory_main/electron.unlocked = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	#if glob.dragging: $".".modulate = Color(0.0, 0.0, 0.0, 0.235)
	#else: $".".modulate = Color(1.0, 1.0, 1.0, 1.0) 
	
	if glob.inv_selected == null:
		sel_name = ""
		sel_desc = ""
	else:
		if glob.inv_selected is element_catto_inv_item:
			if glob.inv_selected.idiot:
				sel_name = glob.inv_selected.idiot_text
				sel_desc = glob.inv_selected.idiot_desc
			else:
				sel_name = tr(glob.inv_selected.sel_name)
				sel_desc = glob.inv_selected.sel_desc
	$desc/name.text = sel_name
	$desc/text.text = sel_desc
	$desc.visible = sel_name != ""
	
	descontop = get_local_mouse_position().y > 0
	
	if descontop == true: $desc/bg.position.y = -233
	else: $desc/bg.position.y = 233
	$desc/bg.flip_v = descontop
	$desc/name.position.y = $desc/bg.position.y-64
	$desc/text.position.y = $desc/bg.position.y-16
	

func _on_nucleus_toggled(button_pressed):
	glob.spawn_nucleus = button_pressed


func _on_back_pressed():
	$"../../../AnimationPlayer".play("invclose")
	#get_tree().paused = false
	glob.pause = false
	glob.inv_open = false
	glob.save()
