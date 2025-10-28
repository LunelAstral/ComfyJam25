## Handles all of the player controls
class_name Player extends CharacterBody2D

#region Declarations
@export_range(0, 5, 0.1) var speed : float = 1.0
@export_range(1, 10, 0.1) var run_speed : float = 2.0

@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D

var dir := Vector2.ZERO
var face := Vector2(0, 1)
var shifting := false
#endregion

#region Events
func _input(event: InputEvent) -> void:
	if not event.is_action_pressed(&"interact") or GameGlobal.paused:
		return
	
	var closest_dist : float = INF
	var closest : Node2D = null
	for interactable in get_tree().get_nodes_in_group(&"can_interact"):
		var dist : float = global_position.distance_to(interactable.global_position)
		if dist < closest_dist:
			closest = interactable
	
	if not closest:
		return
	
	closest.interact()
#endregion

#region Process
func _physics_process(_delta: float) -> void:
	dir = Vector2.ZERO
	if not GameGlobal.paused:
		_get_input()
	_movement()
	_animate()

## Handles the physics based movement for the player.
func _get_input() -> void:
	dir = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	
	if dir.length() > 0.1:
		if absf(dir.x) >= absf(dir.y):
			face = Vector2(dir.x, 0)
		else:
			face = Vector2(0, dir.y)
	
	shifting = Input.is_action_pressed(&"run")

## Handles all the movement in regards to the player.
func _movement() -> void:
	var vel = run_speed if shifting else speed
	move_and_collide(dir * vel)

## Handles all the animation in regards to the player.
func _animate() -> void:
	var anim_name : String = ""
	if dir.length() > 0:
		if shifting:
			anim_name += "run"
		else:
			anim_name += "walk"
	else:
		anim_name += "idle"
	
	if face.x < 0:
		anim_name += "_left"
	elif face.x > 0:
		anim_name += "_right"
	elif face.y < 0:
		anim_name += "_up"
	else:
		anim_name += "_down"
	
	if anim_name != sprite.animation:
		$AnimatedSprite2D.play(anim_name)
#endregion
