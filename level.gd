extends Node2D

@export var level: int = 0

func _ready() -> void:
	visible = level == Globals.level
