extends CenterContainer

@onready var dot_rad : float = 1.0
@onready var dot_col : Color = Color.WHITE

func _ready():
	queue_redraw()

func _process(delta: float):
	pass
	
func _draw():
	draw_circle(Vector2(0,0),dot_rad,dot_col)
