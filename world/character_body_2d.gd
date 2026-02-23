extends CharacterBody2D

enum {
	DOWN,
	UP,
	LEFT,
	RIGHT
}

@onready var anim = $AnimatedSprite2D
var speed = 100
var idle_dir = DOWN

func _physics_process(delta: float) -> void:
	run()
	if Input.is_action_pressed("up"):
		up_move()
	elif  Input.is_action_pressed("down"):
		down_move()
	elif  Input.is_action_pressed("left"):
		left_move()
	elif  Input.is_action_pressed("right"):
		right_move()
	else:
		idle()
	move_and_slide()
	
func run():
	if Input.is_action_pressed("run"):
		speed = 200
	else :
		speed = 100

func up_move():
	anim.play("run_up")
	velocity = Vector2(0, -speed)
	idle_dir = UP
	
func down_move():
	anim.play("run_down")
	velocity = Vector2(0, speed)
	idle_dir = DOWN
	
func right_move():
	anim.flip_h = false
	anim.play("run_right")
	velocity = Vector2(speed , 0)
	idle_dir = RIGHT
	
func left_move():
	anim.flip_h = true
	anim.play("run_right")
	velocity = Vector2(-speed , 0)
	idle_dir = LEFT
	
func idle():
	velocity = Vector2(0, 0)
	if velocity.x == 0 and velocity.y == 0:
		match idle_dir:
			DOWN:
				anim.play("idle_down")
			UP:
				anim.play("idle_up")
			RIGHT:
				anim.play("idle_right")
				anim.flip_h = false
			LEFT:
				anim.play("idle_right")
				anim.flip_h = true
