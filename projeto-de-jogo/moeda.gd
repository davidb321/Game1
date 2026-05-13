extends Area2D
signal Picked

func _ready() -> void:
	$SpriteMoedas.animation = "default"
	$".".position = Vector2(randi_range(20, 460),randi_range(20, 700))
	
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		print("picked")
		$".".position = Vector2(randi_range(20, 460),randi_range(20, 700))
