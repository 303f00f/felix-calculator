// thx https://www.youtube.com/watch?v=AniAoJC6QAc
// for the raylib tutorial
package main

import "drawing"
import "core:fmt"
import "vendor:raylib"

main :: proc() {
	// running
	raylib.InitWindow(400, 600, "felix calculator")

	drawing.init()
	// background_texture: raylib.Texture2D = raylib.LoadTexture("RESOURCES/background.jpg")

	for !raylib.WindowShouldClose() {
		raylib.BeginDrawing()

		// drawing happens
		drawing.draw()

		raylib.EndDrawing()
	}

	// raylib.UnloadTexture(background_texture)
	drawing.deinit()

	// closing
	raylib.CloseWindow()
}