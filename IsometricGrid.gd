
class_name IsometricGrid
extends RefCounted

# AFTER YOU - Isometric Grid System

const TILE_WIDTH: float = 64.0
const TILE_HEIGHT: float = 32.0

const HALF_WIDTH: float = TILE_WIDTH / 2.0
const HALF_HEIGHT: float = TILE_HEIGHT / 2.0


# Izgara koordinatını dünya koordinatına dönüştürür.
static func grid_to_world(cell: Vector2i) -> Vector2:

    var world_x: float = (cell.x - cell.y) * HALF_WIDTH
    var world_y: float = (cell.x + cell.y) * HALF_HEIGHT

    return Vector2(world_x, world_y)


# Dünya koordinatını en yakın ızgara hücresine dönüştürür.
static func world_to_grid(position: Vector2) -> Vector2i:

    var normalized_x: float = position.x / HALF_WIDTH
    var normalized_y: float = position.y / HALF_HEIGHT

    var grid_x: float = (normalized_x + normalized_y) / 2.0
    var grid_y: float = (normalized_y - normalized_x) / 2.0

    return Vector2i(roundi(grid_x), roundi(grid_y))


# Hücrenin belirlenen ızgara sınırlarında olup olmadığını kontrol eder.
static func is_inside_grid(
    cell: Vector2i,
    width: int,
    height: int
) -> bool:

    return (
        cell.x >= 0
        and cell.y >= 0
        and cell.x < width
        and cell.y < height
    )


# Dört komşu hücreyi döndürür.
static func get_neighbors(cell: Vector2i) -> Array[Vector2i]:

    return [
        Vector2i(cell.x + 1, cell.y),
        Vector2i(cell.x - 1, cell.y),
        Vector2i(cell.x, cell.y + 1),
        Vector2i(cell.x, cell.y - 1)
    ]
