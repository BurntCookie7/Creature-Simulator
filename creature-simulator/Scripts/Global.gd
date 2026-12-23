extends Node

var mapTexture: Sprite2D
var mapSize: Vector2 = Vector2(150, 100)
var mapGenerated: bool
var canvasLayer: CanvasLayer
var tileMap: TileMapLayer
var population: int = 0
var seed: int
