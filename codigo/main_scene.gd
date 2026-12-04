extends Node
@export_category("escenas precargadas")
@export var menu_principal:PackedScene

var ui: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ui = menu_principal.instantiate()
	add_child(ui)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
