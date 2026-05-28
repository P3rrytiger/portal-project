@tool
extends CompositorEffect
class_name Render_thing

# Called when the node enters the scene tree for the first time.
func _render_callback(effect_callback_type: int, render_data: RenderData):
	var buffer = render_data.get_render_scene_buffers()
	buffer
