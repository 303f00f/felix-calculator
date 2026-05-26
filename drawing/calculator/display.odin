package calculator

import "core:fmt"
import "core:strings"
import "core:strconv"
import "../../libraries/tinyexpr"

display_text : string = ""

append_display :: proc(string_to_append: string) {
    // odin is actually so cool i am not even lying
    string_builder := strings.builder_make()

    strings.write_string(&string_builder, display_text)
    strings.write_string(&string_builder, string_to_append)
    
    display_text = strings.to_string(string_builder)
}

calculate_display :: proc() {
    error_position : i32 = 0
    // i love you tinyexpr i was NOT writing the parser myself when its alraedy 1:02 am
    calculated: f64 = tinyexpr.te_interp(strings.clone_to_cstring(display_text), &error_position) // im seriously going to do something evil i was sitting here for a good 10 minutes realizing i had the expression set to "5*5"

    if (error_position != 0) // according to tinyexpr api if this isnt 0 its equal to the position of the parse error https://github.com/codeplea/tinyexpr?tab=readme-ov-file
    {display_text = "SYNTAX ERROR"; return}


    // i just copied this from https://pkg.odin-lang.org/core/strconv/ i have no clue what buf[:] is update: i kinda know i dont know what slices are
    buf: [32]byte

    builder := strings.builder_make()
    display_text_byte_slice := strconv.generic_ftoa(buf[:], calculated, 'g', 32, 64) // +25.000???
    
    if display_text_byte_slice[0] == '+' { // i have no idea how to remove this plus at the beginning otherwise
        display_text_byte_slice = display_text_byte_slice[1:len(display_text_byte_slice)]
    }

    strings.write_bytes(&builder, display_text_byte_slice) // holy pain then realizing i just had to use the builder
    display_text = strings.to_string(builder)
}