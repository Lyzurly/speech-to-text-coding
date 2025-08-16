extends CharacterBody2D
static var ref: CharacterBody2D


const SPEED = 25.0
const MAX_SPEED = 100.0
const JUMP_VELOCITY = -300.0
var current_speed: float
var clamped_current_speed: float
var jump_count: int = 0
func _init() -> void:
	ref = self
@onready var animation: AnimationPlayer = %AnimationPlayer	
func _ready() -> void:
	Globals.noise_made.connect(_on_noise_made)

	
func _on_noise_made() -> void:
	if jump_count < 3: 
		velocity.y = JUMP_VELOCITY
		animation.play("Pulse")
		jump_count += 1
func _physics_process(delta: float) -> void:
	#if global_position.y >= 700.:
		#get_tree().call_deferred("reload_current_scene")
	current_speed += SPEED * delta
	clamped_current_speed = clampf(current_speed,0,MAX_SPEED)
	velocity.x = clamped_current_speed
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jump_count = 0


		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _on_finish_body_entered(body: Node2D) -> void:
	print("finish line entered")
	if body is CharacterBody2D:
		%Label.visible = true
		#Globals.level += 1
		#get_tree().reload_current_scene()
