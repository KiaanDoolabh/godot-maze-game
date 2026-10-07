extends CharacterBody2D


@export var speed: float = 200.0


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


var start_position = Vector2.ZERO


# -----------------------------------
# START
# -----------------------------------

func _ready():

	# Player is Layer 2.
	collision_layer = 2


	# Player physically collides
	# with maze walls on Layer 1.
	#
	# Player does NOT physically collide
	# with Orcs. The Orc's AttackArea
	# handles attacks.
	collision_mask = 1


# -----------------------------------
# MOVEMENT
# -----------------------------------

func _physics_process(_delta):

	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)


	velocity = (
		direction * speed
	)


	move_and_slide()


	# ----------------------------
	# ANIMATION
	# ----------------------------

	if direction == Vector2.ZERO:

		animated_sprite.play(
			"idle"
		)

	else:

		animated_sprite.play(
			"walk"
		)


	# ----------------------------
	# FACE LEFT / RIGHT
	# ----------------------------

	if direction.x < 0:

		animated_sprite.flip_h = true


	elif direction.x > 0:

		animated_sprite.flip_h = false


# -----------------------------------
# SET START
# -----------------------------------

func set_start_position(new_position):

	start_position = new_position

	global_position = new_position


# -----------------------------------
# RESPAWN
# -----------------------------------

func respawn():

	global_position = start_position

	velocity = Vector2.ZERO
