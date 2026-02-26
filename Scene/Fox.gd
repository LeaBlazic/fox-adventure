extends CharacterBody2D
const GRAVITY : int = 4200
const JUMP_SPEED : int = -1800
const FAST_FALL_MULTIPLIER := 2.5    # <-- DODAN
@onready var jumpsound = $JumpSound
var has_jumped = false
func _physics_process(delta):
	velocity.y += GRAVITY * delta
	# FOX JE NA TLEH
	if is_on_floor():
		# resetiramo skok
		has_jumped = false
		if not get_parent().game_running:
			$AnimatedSprite2D.play("idle")
		else:
			$RunCol.disabled = false
			# SKOK
			if Input.is_action_pressed("ui_accept"):
				velocity.y = JUMP_SPEED
				if not has_jumped:
					jumpsound.play()
					has_jumped = true
			# SKLANJANJE
			elif Input.is_action_pressed("ui_down"):
				$AnimatedSprite2D.play("duck")
				$RunCol.disabled = true
			# TEK
			else:
				$AnimatedSprite2D.play("run")
	# FOX JE V ZRAKU
	else:
		# FAST FALL
		if Input.is_action_pressed("ui_down") and velocity.y > 0:
			velocity.y += GRAVITY * (FAST_FALL_MULTIPLIER - 1) * delta
		$AnimatedSprite2D.play("jump")
	move_and_slide()
