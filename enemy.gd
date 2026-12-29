extends CharacterBody2D

signal punch

const speed = 300.0
var screen_size
var default_color
var isIdle = false
var isAttacking = false
var isBlocking = false

func resetState():
	isIdle = false
	isAttacking = false
	isBlocking = false
func setState():
	if ($StateTimer.time_left == 0):
		var variant = randi_range(0, 2)
		if (variant == 0):
			isIdle = true
		elif (variant == 1):
			isAttacking = true
		else:
			isBlocking = true
		$StateTimer.start()
	
	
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
	if (!isIdle && !isAttacking && !isBlocking):
		setState()
	else:
		if (isIdle):
			$ColorRect.color = default_color
		if (isAttacking):
			$ColorRect.color = 'ff0000'
			if (move_and_slide()):
				punch.emit()
		if (isBlocking):
			$ColorRect.color = '0000ff'
	if ($StateTimer.time_left == 0):
		resetState()
		setState()
