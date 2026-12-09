@tool
class_name Board extends Node2D
@export var size : Vector2i = Vector2i(10,10)
@export var grid_pixel_size := 50.0;
func vector_grid_pixel_size(): return Vector2(grid_pixel_size,grid_pixel_size);
@export var layers : Dictionary[Enums.Layers, BoardLayer];

func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	
	# Grid
	draw_rect(Rect2(Vector2.ZERO,size*grid_pixel_size),Color.GRAY)
	for curx in size.x:
		for cury in size.y:
			if curx % 2 == 0:
				if cury % 2 == 0:
					draw_rect(Rect2(Vector2(curx,cury) * grid_pixel_size,Vector2(grid_pixel_size, grid_pixel_size)),Color.DARK_GRAY)
				else:
					draw_rect(Rect2(Vector2(curx+1,cury) * grid_pixel_size,Vector2(grid_pixel_size, grid_pixel_size)),Color.DARK_GRAY)

	# Mouse square
	if tile_out_of_bounds(get_mouse_to_grid()):
		return;
	var r := Rect2(get_mouse_to_grid()*grid_pixel_size, Vector2(grid_pixel_size,grid_pixel_size));
	draw_rect(r,Color.WHITE,false)
	

func get_mouse_to_grid() -> Vector2i:
	var mxy := get_local_mouse_position();
	return floor(mxy/grid_pixel_size)

func tile_out_of_bounds(tile:Vector2i) -> bool:
	return (tile.x >= size.x or tile.x < 0) or (tile.y >= size.y or tile.y < 0);
