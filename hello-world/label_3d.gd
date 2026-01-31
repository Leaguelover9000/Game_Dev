extends Label3D

@export var float_height: float = 1.0
@export var float_speed: float = 1.0

var start_y: float
var time: float = 0.0

func _ready():
	start_y = position.y

func _process(delta):
	time += delta
	position.y = start_y + sin(time * float_speed) * float_height
