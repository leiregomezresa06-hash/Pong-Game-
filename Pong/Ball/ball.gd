extends CharacterBody2D
# randi es para generar números enteros aleatorios.
# % es el operador módulo
# Si el resto es par, es decir da 0, entonces se va a la derecha. Da 1, entonces se ejecuta lo del else.

var speed = 500
func _ready():
	set_ball_velocity()

func set_ball_velocity():
	if randi() % 2 == 0:
		velocity.x = 1
	else:
		velocity.x = -1
	if randi() % 2 == 0:
		velocity.y = 1
	else:
		velocity.y = -1
	
	velocity *= speed

#la pelota saldrá en una de las cuatro direcciones, una x
func _physics_process(delta):
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())
