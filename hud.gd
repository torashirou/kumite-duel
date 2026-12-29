extends CanvasLayer

signal start_game

func start_timer():
	$TimeLabel.show()
	$GameTimer.start();

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
func update_score(playerScore, enemyScore):
	$ScoreLabel.text = "%d : %d" % [playerScore, enemyScore]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Message.hide()
	$ScoreLabel.hide()
	$TimeLabel.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print($GameTimer.time_left)
	if ($GameTimer.time_left > 0):
		$TimeLabel.text = "%02d" % floor($GameTimer.time_left)


func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()
	$ScoreLabel.show()


func _on_message_timer_timeout() -> void:
	$Message.hide()
