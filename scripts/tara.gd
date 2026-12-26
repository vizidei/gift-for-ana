extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var pickup_area: Area2D = $PickupArea


@export var player : CharacterBody2D
@export var follow_delay : int = 20
@export var height_offset :Vector2 = Vector2.ZERO

var trail: Array[Dictionary] = []
var last_position : Vector2 = Vector2.INF
var on_floor : bool = true

func _on_pickup_area_body_entered(body: Node2D) -> void:
	if player == null and body is CharacterBody2D and body.is_in_group("player"):
		player = body
		print("tara found")


func _physics_process(_delta: float) -> void:
	if player == null:
		#_play("idle")
		return
 
	_record_player()
 
	# Move if far enough behind, or keep going until the pet has landed
	if trail.size() > follow_delay or (not on_floor and not trail.is_empty()):
		_move_along_trail()
	#else:
		#_play("idle")
 
 
func _record_player() -> void:
	# Only record when the player moves, so the pet doesn't walk into them
	if player.global_position.distance_to(last_position) > 0.5:
		last_position = player.global_position
		trail.append({"position": last_position, "on_floor": player.is_on_floor()})
 
 
func _move_along_trail() -> void:
	var point: Dictionary = trail.pop_front()
	var target: Vector2 = point["position"] + height_offset
	var movement := target - global_position
 
	global_position = target
	on_floor = point["on_floor"]
 
	if animated_sprite_2d and absf(movement.x) > 0.1:
		animated_sprite_2d.flip_h = movement.x < 0  # Assumes your art faces right
 
	#if not on_floor:
		#_play("jump")
	#elif absf(movement.x) > 0.1:
		#_play("run")
	#else:
		#_play("idle")
 
 
#func _play(animation: String) -> void:
	#if animated_sprite_2d and animated_sprite_2d.animated_sprite_2d_frames and animated_sprite_2d.sprite_frames.has_animation(animation):
		#animated_sprite_2d.play(animation)
 
 
# Call this after the player respawns or teleports
func reset() -> void:
	trail.clear()
	last_position = Vector2.INF
	on_floor = true
	if player:
		global_position = player.global_position + height_offset
