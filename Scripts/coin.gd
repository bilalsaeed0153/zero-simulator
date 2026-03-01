extends Area2D

@onready var coin_sound = $CoinSound

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("+1 coin")
		coin_sound.play()
		
		# Hide the coin so it disappears immediately
		visible = false
		$CollisionShape2D.disabled = true
		
		# Wait for sound to finish before deleting
		await coin_sound.finished
		queue_free()
