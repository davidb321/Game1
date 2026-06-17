extends CanvasLayer

@export var level = "Level: 0"
@export var coins = "Coins: 0"
@export var message = ""


signal start_game

func _process(delta: float) -> void:
	$MessageLabel.text = message
	$MarginContainer/CoinMarker.text = str(coins)
	$MarginContainer/LevelMarker.text = str(level)

func _on_button_pressed() -> void:
	start_game.emit()
	$Button.visible = false
