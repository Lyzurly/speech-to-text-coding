extends StaticBody2D
@onready var collision: CollisionShape2D = $CollisionShape2D

@export var level: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collision.disabled = not level == Globals.level
