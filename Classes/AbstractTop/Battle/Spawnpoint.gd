@tool @icon("res://Art/Editor/plus_in_circle.svg")
class_name Spawnpoint extends Sprite2D

@export var spawn : Unit :
	set(a):
		spawn = a;
		if !Engine.is_editor_hint() or get_parent() == null:
			return
		if a != null:
			self.texture = a.graphics;
		else:
			self.texture = load("res://Art/Icon/UI_Cat_Icon.svg")
		
		scale = (get_parent().get_parent() as Board).vector_grid_pixel_size() / texture.get_size()
@export var board_position : Vector2i : 
	set(a):
		board_position = a;
		if !Engine.is_editor_hint() or get_parent() == null:
			return
		var mb = (get_parent().get_parent() as Board);
		position = (mb.grid_pixel_size * a) + ( mb.vector_grid_pixel_size() / 2);
@onready var my_board_layer : BoardLayer = get_parent();
@onready var my_board : Board = get_parent().get_parent();
@export_enum("no","player") var special = "no";

func _ready() -> void:
	if !Engine.is_editor_hint():
		visible = false
