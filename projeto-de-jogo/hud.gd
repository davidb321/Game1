extends CanvasLayer

@export var level = 0
@export var coins = 0
@export var message = ""


signal start_game

func show_message(message):
	$MessageLabel.text = message
	$MessageLabel.show()
	$Timer.start()

func _on_timer_timeout() -> void:
	$MessageLabel.hide()



func _on_button_pressed() -> void:
	start_game
