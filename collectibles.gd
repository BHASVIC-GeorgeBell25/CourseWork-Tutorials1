extends Node2D


var Cherry = preload("res://Collectibles/cherry.tscn")

func _on_timer_timeout() -> void:
	var cherryTemp = Cherry.instantiate()
	var rng = RandomNumberGenerator.new()
	var ranint = rng.randi_range(10,400)
	cherryTemp.position = Vector2(ranint, 296)
	add_child(cherryTemp)
