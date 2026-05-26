package CalcButton

import "core:fmt"
import "vendor:raylib"

// calc is short for calculator
CalcButtonCallback :: struct {
    isPressed: bool,
    callback: proc() -> ()
}

//zzzzzzzzzzzzzzzzzzzzzzzzzzzzz

// naming scheme changes for this file because i want it to be like raylib i think? i dont even know what im doing anymore
DrawCalcButton :: proc(texture: raylib.Texture2D, position: raylib.Vector2, scale: f32, text: cstring, callback: ^CalcButtonCallback) {
    // fmt.println(button)
    bounding_rect: raylib.Rectangle = {position.x, position.y, f32(texture.width), f32(texture.height)}
    mouse_position := raylib.GetMousePosition()

    mouse_pressed := raylib.IsMouseButtonDown(raylib.MouseButton.LEFT)
    is_hovering := raylib.CheckCollisionPointRec(mouse_position, bounding_rect)
    buttonPressed := mouse_pressed && is_hovering

    tint := raylib.WHITE
    if (buttonPressed)
    {tint = {100, 100, 100, 255}}
    else if (is_hovering)
    {tint = raylib.GRAY}

    raylib.DrawTextureEx(texture, position, 0, scale, tint)
    raylib.DrawText(text, i32(position.x+20), i32(position.y+8), 30, raylib.BLACK)

    if (!buttonPressed && callback^.isPressed)
    {callback.callback()}

    callback^.isPressed = buttonPressed
}