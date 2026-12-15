extends CharacterBody2D

signal punch
signal kick

const speed = 300.0
var screen_size
var default_color

func _ready():
	screen_size = get_viewport_rect().size
	default_color = $ColorRect.color
	position.x = screen_size.x / 2 - 100
	position.y = screen_size.y / 2 - 20
	hide()
	
func reset_position():
	position.x = screen_size.x / 2 - 100
	position.y = screen_size.y / 2 - 20

func _physics_process(delta: float) -> void:
	var velocity = Vector2.ZERO
	$ColorRect.color = default_color
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("punch"):
		$ColorRect.color = 'ff0000'
	if Input.is_action_pressed("kick"):
		$ColorRect.color = '00ff00'
	if Input.is_action_pressed("block"):
		$ColorRect.color = '0000ff'
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
	
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	if (move_and_slide()):
		if Input.is_action_pressed("punch"):
			punch.emit()
		if Input.is_action_pressed("kick"):
			kick.emit()
	else:
		if Input.is_action_pressed("punch") || Input.is_action_pressed("kick"):
			print('Maai')
