package drawing

import "vendor:raylib"


resources : struct {
    textures: map[string]raylib.Texture2D
} = {
    textures = {}
}

init :: proc() {
    textures := &(resources.textures)

    textures^["background"] = raylib.LoadTexture("RESOURCES/background.jpg")
    textures^["operator"] = raylib.LoadTexture("RESOURCES/operator.png")
    textures^["number"] = raylib.LoadTexture("RESOURCES/number.png")
    textures^["equals"] = raylib.LoadTexture("RESOURCES/equals.png")
    textures^["special"] = raylib.LoadTexture("RESOURCES/special.png")
    textures^["display"] = raylib.LoadTexture("RESOURCES/display.png")
}

deinit :: proc()
{
    for _, texture in resources.textures {
        raylib.UnloadTexture(texture)
    }
}