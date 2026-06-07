extends CharacterBody2D


var SPEED = 50
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var player
var chase = false

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	if chase == true:
		get_node("AnimatedSprite2D").play("Jump")
		player = get_node("Player3/Player")
		var direction = (player.position - self.position).normalised()
		if direction.x >0:
			get_node("AnimatedSprite2D").flip_h = true
		else:
			get_node("AnimatedSprite2D").flip_h = false
		velocity.x = direction.x * SPEED
	else:
		velocity.x = 0
		get_node("AnimatedSprite2D").play("Idle")
	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name =="Player":
		chase = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name =="Player":
		chase = false
	


func _on_player_death_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		death()
		
func _on_player_collision_area_entered(body: Node2D) -> void:
	if body.name == "Player":
		Game.playerHP -= 3
		death()
		
func death():
	Game.gold += 5
	Utils.saveGame
	chase = false
