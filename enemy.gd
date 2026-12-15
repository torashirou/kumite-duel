extends CharacterBody2D

var screen_size
var default_color

func _ready():
	screen_size = get_viewport_rect().size
	default_color = $ColorRect.color
	position.x = screen_size.x / 2 + 100
	position.y = screen_size.y / 2 - 20
	hide()

func reset_position():
	position.x = screen_size.x / 2 + 100
	position.y = screen_size.y / 2 - 20

func _physics_process(delta: float) -> void:
	pass
