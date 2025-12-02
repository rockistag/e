extends CharacterBody3D

@onready var nav = $NavigationAgent3D
@onready var mesh = $MeshInstance3D
@onready var particles = $GPUParticles3D


@export var health = 5

@export var SPEED = 6
var gravity = 9.8

func _process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y -=2
	var nextloc = nav.get_next_path_position()
	var curloc = global_transform.origin
	var newvel = (nextloc - curloc).normalized() * SPEED
	
	velocity = velocity.move_toward(newvel,0.25)
	move_and_slide()
	
	if health == 0:
		mesh.visible=false
		particles.emitting=true
		await get_tree().create_timer(0.25).timeout
		queue_free()
	
func target_position(target):
	nav.target_position = target
