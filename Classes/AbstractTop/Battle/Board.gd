@tool
class_name Board extends Node2D
@export var size : Vector2i = Vector2i(10,10)
@export var grid_pixel_size := 50.0;
func vector_grid_pixel_size(): return Vector2(grid_pixel_size,grid_pixel_size);
@export var layers : Dictionary[Enums.Layers, BoardLayer];

func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	
	draw_rect(Rect2(Vector2.ZERO,size*grid_pixel_size),Color.WHITE)
	
	# Mouse square
	if (get_mouse_to_grid().x >= size.x or get_mouse_to_grid().x < 0) or (get_mouse_to_grid().y >= size.y or get_mouse_to_grid().y < 0):
		return;
	var r := Rect2(get_mouse_to_grid()*grid_pixel_size, Vector2(grid_pixel_size,grid_pixel_size));
	draw_rect(r,Color.AQUA,false)
	

func get_mouse_to_grid() -> Vector2i:
	var mxy := get_local_mouse_position();
	return floor(mxy/grid_pixel_size)
