extends CharacterBody2D

@export var y_speed = -250
@export var angle = [-250, 250]



func _physics_process(delta):
	if Input.is_action_just_pressed("start") and !GameManager.started:
		play_game()
	if GameManager.started:
		var colission = move_and_collide(velocity * delta)
		if colission != null:
			velocity = velocity.bounce(colission.get_normal())
			
			#verifica se o nome do objeto colidido contem "Block"
			var collided_object = colission.get_collider()
			
			if "block" in collided_object.name:
				collided_object.queue_free()#destroi o bloco
	
	
func play_game():
	GameManager.started = true
	velocity = Vector2(angle.pick_random(), y_speed)
