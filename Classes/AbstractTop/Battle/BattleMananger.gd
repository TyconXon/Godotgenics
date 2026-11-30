class_name BattleMananger
extends Node


@export var current_round := 1;
@export var run_aways := 0;
@export var board : Board;
@export var timeline : Array[Pawn]
@export_group("Nodes")
@export var timeline_h_box: HBoxContainer

signal perform_trigger(which : Enums.Trigger, context : EffectCallable.EffectContext)


#region Engine Entrypoints
# --- 
# --- Engine Entrypoints
# ---

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_timeline_setup();
	_timeline_redisplay();
	print(timeline);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#endregion
#region Proceedures
# ---
# --- Proceedures
# ---


## Set-up the timeline at the start of every round, using initiative and <extra turns>.
func _timeline_setup():
	var all_characters : Array[Pawn] = all_pawns_from_layer(Enums.Layers.characters)
	all_characters.sort_custom(func(a:Pawn,b:Pawn):return a.constituent.get_initiative() > b.constituent.get_initiative())
	timeline = all_characters
	
func _timeline_redisplay():
	for a in timeline_h_box.get_children():
		a.queue_free()
	for pwn: Pawn in timeline:
		var new_card : TextureButton = TextureButton.new();
		new_card.texture_normal = pwn.constituent.graphics
		new_card.stretch_mode = TextureButton.STRETCH_SCALE
		new_card.custom_maximum_size = Vector2(50,50)
		timeline_h_box.add_child(new_card)



#endregion
#region Helper Methods
# ---
# --- Helper Methods
# ---

func all_pawns() -> Array[Unit]:
	var culmination: Array = [];
	for layer:BoardLayer in board.layers.values():
		culmination.append_array(layer.data)
	return culmination;
	
func all_pawns_from_layer(layer: Enums.Layers) -> Array[Pawn]:
	return board.layers[layer].data;
#endregion
