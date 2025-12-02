extends CharacterBody3D

@onready var neck = $Neck
@onready var camera = $Neck/Camera3D

@export var SPEED = 8.0
@export var JUMP_VELOCITY = 4.5
@export var SENSITIVITY = 1.0

var canJump=true
var canDash=true
var canFire=true

var bullet = load("res://bullet.tscn")
@onready var pos = $Neck/Camera3D/pos

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			neck.rotate_y(-event.relative.x*(SENSITIVITY*0.002))
			camera.rotate_x(-event.relative.y*(SENSITIVITY*0.002))
			camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90), deg_to_rad(90))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		$JumpTimer.start()

	# Handle jump.
	if Input.is_action_pressed("jump") and $JumpTimer.is_stopped()==false:
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction = (neck.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		if $Control/DashProg.value == 100:
			canDash=true
		
		if(Input.is_action_just_pressed("dash") and canDash==true):
			SPEED*=10
			velocity = direction * SPEED
			canDash=false
			$DashTimer.start()
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	if global_position.y < -3.5:
		position=get_parent().get_node("ResPoint").position
		
	if $Control/ShootProg.value == 100:
		canFire=true
		
	if Input.is_action_just_pressed("shoot") and canFire==true:
		canFire=false
		var instance = bullet.instantiate()
		instance.position=pos.global_position
		instance.transform.basis=pos.global_transform.basis
		get_parent().add_child(instance)

func _on_dash_timer_timeout() -> void:
	SPEED=8.0
