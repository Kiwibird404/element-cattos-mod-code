class_name Catto extends CattoObject
## A standalone cat character, customizable.

## The coordinates that the Catto is currently looking at
var look_target := Vector2(0.0, 0.0)
## Catto AI. Time in seconds left before the catto will attempt to look somewhere else
var looktimer := 5.0
## Catto AI. Time in seconds left before the catto will attempt to move
var movetimer := 10.0

## Helper node for managing particles, may be null
var background_effects: Node2D

# The offset applied to the face node to make it look like the catto is looking somewhere
# Automatically handled by the update_face_offset function
var _face_offset := Vector2(0.0, 0.0)

## Makes the catto look at a specific position
func catto_look_at_location(target_position: Vector2, is_looking_away: bool = false) -> void:
	look_target = target_position
	update_face_offset(is_looking_away)


## Makes the catto look at a specific CattoObject
func catto_look_at_object(object: CattoObject, is_looking_away: bool = false) -> void:
	catto_look_at_location(object.location, is_looking_away)

# Updates the face offset of the catto
func update_face_offset(is_inverted: bool) -> void:
	var _offset := Vector2(look_target.x - position.x, look_target.y - position.y)
	
	if is_inverted: _offset *= -1
	
	_face_offset.x = clampf(_offset.x, -8.0, 8.0)
	_face_offset.y = clampf(_offset.y, -8.0, 4.0)
	
	# TODO: Add face node reference and update here
