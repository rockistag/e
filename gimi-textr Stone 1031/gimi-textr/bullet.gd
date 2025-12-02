extends Node3D

@onready var speed = 50
@onready var mesh = $MeshInstance3D
@onready var raycast = $RayCast3D
@onready var particles = $GPUParticles3D

func _process(delta):
	position+=transform.basis * Vector3(0,0,-speed) * delta
	if raycast.is_colliding():
		var collision = raycast.get_collider()
		if collision.is_in_group("enemy") == true:
			collision.health-=1
		mesh.visible=false
		particles.emitting=true
		await get_tree().create_timer(1.0).timeout
		queue_free()

func _on_life_timeout() -> void:
	queue_free()
