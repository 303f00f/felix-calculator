package drawing

import "core:strconv"
import "CalcButton"
import "calculator"
import "core:fmt"
import "core:strings"




clear_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.display_text = ""
}}
equals_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.calculate_display()
}}

// operator buttons
plus_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("+")
}}
minus_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("-")
}}
mult_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("*")
}}
div_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("/")
}}

// number buttons (this was the easiest solution) (actually its not but im too far in and i want to go to sleep)
number1_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("1")
}}
number2_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("2")
}}
number3_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("3")
}}
number4_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("4")
}}
number5_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("5")
}}
number6_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("6")
}}
number7_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("7")
}}
number8_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("8")
}}
number9_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("9")
}}
number0_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display("0")
}}
point_callback : CalcButton.CalcButtonCallback = {false, proc() {
    calculator.append_display(".")
}}

