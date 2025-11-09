class_name LevelTileMap
extends TileMap

# Called when the node enters the scene tree for the first time.
func _ready():
	var bounds = GetTilemapBounds()
	if bounds.size() == 2:
		LevelManager.ChangeTilemapBounds(bounds)
	else:
		print("⚠️ Could not compute tilemap bounds.")
		

func GetTilemapBounds() -> Array[Vector2]:
	# Step 1: Get the TileMapLayer node
	var layer = $Layer1  # Replace with your actual layer name
	if layer == null:
		push_warning("Layer1 not found!")
		return []

	# Step 2: Get the used rectangle of tiles in the layer
	var used_rect: Rect2i = layer.get_used_rect()
	if used_rect.size == Vector2i.ZERO:
		print("⚠️ No tiles found in Layer1!")
		return []

	# Convert cell coordinates to world coordinates safely
	var tile_size: Vector2 = Vector2(layer.tile_set.tile_size)  # Vector2 for floats
	var top_left: Vector2 = Vector2(used_rect.position.x, used_rect.position.y) * tile_size
	var bottom_right: Vector2 = Vector2(
		used_rect.position.x + used_rect.size.x,
		used_rect.position.y + used_rect.size.y
	) * tile_size

	# Optional: add a small padding if needed
	var padding: float = 0
	top_left -= Vector2(padding, padding)
	bottom_right += Vector2(padding, padding)

	print("✅ Tilemap bounds:", top_left, bottom_right)
	return [top_left, bottom_right]
