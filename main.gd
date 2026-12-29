extends Node

var playerScore
var enemyScore

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func end_game():
	$Player.hide()
	$Enemy.hide()
	$HUD/TimeLabel.hide()
	
func new_game():
	playerScore = 0
	enemyScore = 0
	$HUD.update_score(playerScore, enemyScore)
	$HUD.start_timer();
	$Player.show()
	$Enemy.show()
	$FightTimer.start()
	
func reset_position():
	$Player.reset_position()
	$Enemy.reset_position()
	
func _on_player_punch() -> void:
	if ($Enemy.isBlocking):
		$HUD.show_message("Player Uketemasu")
	else:
		playerScore += 1
		$HUD.update_score(playerScore, enemyScore)
		
	reset_position()
	if (playerScore >= 6):
		$HUD.show_message("Player No Kachi")
		end_game()

func _on_player_kick() -> void:
	if ($Enemy.isBlocking):
		$HUD.show_message("Player Uketemasu")
	else:
		playerScore += 2
		$HUD.update_score(playerScore, enemyScore)
	
	reset_position()
	if (playerScore >= 6):
		$HUD.show_message("Player No Kachi")
		end_game()
		
func _on_enemy_punch() -> void:
	if (Input.is_action_pressed("block")):
		$HUD.show_message("Enemy Uketemasu")
	else:
		enemyScore += 1
		$HUD.update_score(playerScore, enemyScore)
		
	reset_position()
	if (enemyScore >= 6):
		$HUD.show_message("Player No Kachi")
		end_game()


func _on_fight_timer_timeout() -> void:
	if (playerScore > enemyScore):
		$HUD.show_message("Player No Kachi")
	elif (enemyScore > playerScore):
		$HUD.show_message("Enemy No Kachi")
	else:
		$HUD.show_message("Hikiwake")
	end_game()
