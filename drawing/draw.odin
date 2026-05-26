package drawing

import "core:strings"
import "core:fmt"
import "vendor:raylib"
import "CalcButton"
import "calculator"

draw :: proc() {
    raylib.ClearBackground(raylib.RED)

    // fmt.println(resources.textures["background"])
    raylib.DrawTexture(resources.textures["background"], 0, 0, raylib.WHITE)
    raylib.DrawTexture(resources.textures["display"], 10, 10, raylib.WHITE)

    raylib.DrawText(strings.clone_to_cstring(calculator.display_text), 30, 30, 20, raylib.BLACK)
    // fmt.println(strings.clone_to_cstring(calculator.display_text))
    // fmt.println(calculator.display_text)

    // equals
    CalcButton.DrawCalcButton(resources.textures["equals"], {300, 400}, 1, "=", &equals_callback)
    //clear
    CalcButton.DrawCalcButton(resources.textures["special"], {0, 120}, 1, "AC", &clear_callback)

    // operators
    CalcButton.DrawCalcButton(resources.textures["operator"], {300, 200}, 1, "+", &plus_callback)
    CalcButton.DrawCalcButton(resources.textures["operator"], {300, 200+40*1}, 1, "-", &minus_callback)
    CalcButton.DrawCalcButton(resources.textures["operator"], {300, 200+40*2}, 1, "*", &mult_callback)
    CalcButton.DrawCalcButton(resources.textures["operator"], {300, 200+40*3}, 1, "/", &div_callback)

    // number buttons (this was the easiest solution) (actually its not but im too far in)
    CalcButton.DrawCalcButton(resources.textures["number"], {0, 200}, 1, "1", &number1_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {100, 200}, 1, "2", &number2_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {200, 200}, 1, "3", &number3_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {0, 300}, 1, "4", &number4_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {100, 300}, 1, "5", &number5_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {200, 300}, 1, "6", &number6_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {0, 400}, 1, "7", &number7_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {100, 400}, 1, "8", &number8_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {200, 400}, 1, "9", &number9_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {100, 500}, 1, "0", &number0_callback)
    CalcButton.DrawCalcButton(resources.textures["number"], {200, 500}, 1, ".", &point_callback)
    // CalcButton.DrawCalcButton(resources.textures["number"], {0, 0}, 1, &test, 3)
}
