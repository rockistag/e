extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("shoot") and $ShootProg.value==100 and get_parent().canFire==false):
		$ShootProg.value=0
	if(Input.is_action_just_pressed("dash") and $DashProg.value==100 and get_parent().canDash==false):
		$DashProg.value=0
	if Input.is_action_pressed("ui_cancel"):
		get_tree().quit()
	if Input.is_action_pressed("ui_pause"):
		get_tree().set_deferred("paused", true)
	if Input.is_action_pressed("ui_unpause"):
		get_tree().set_deferred("paused", false)

func _on_dash_prog_t_timeout() -> void:
	$DashProg.value+=5


func _on_shoot_prog_t_timeout() -> void:
	$ShootProg.value+=10
