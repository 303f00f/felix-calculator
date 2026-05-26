// SPDX-License-Identifier: Zlib
/*
 * TINYEXPR - Tiny recursive descent parser and evaluation engine in C
 *
 * Copyright (c) 2015-2020 Lewis Van Winkle
 *
 * http://CodePlea.com
 *
 * This software is provided 'as-is', without any express or implied
 * warranty. In no event will the authors be held liable for any damages
 * arising from the use of this software.
 *
 * Permission is granted to anyone to use this software for any purpose,
 * including commercial applications, and to alter it and redistribute it
 * freely, subject to the following restrictions:
 *
 * 1. The origin of this software must not be misrepresented; you must not
 * claim that you wrote the original software. If you use this software
 * in a product, an acknowledgement in the product documentation would be
 * appreciated but is not required.
 * 2. Altered source versions must be plainly marked as such, and must not be
 * misrepresented as being the original software.
 * 3. This notice may not be removed or altered from any source distribution.
 */
package tinyexpr

te_expr :: struct {
	type: i32,

	using _: struct #raw_union {
		value:    f64,
		bound:    ^f64,
		function: rawptr,
	},

	parameters: [1]rawptr,
}

TE_VARIABLE  :: 0
TE_FUNCTION0 :: 8
TE_FUNCTION1 :: 9
TE_FUNCTION2 :: 10
TE_FUNCTION3 :: 11
TE_FUNCTION4 :: 12
TE_FUNCTION5 :: 13
TE_FUNCTION6 :: 14
TE_FUNCTION7 :: 15
TE_CLOSURE0  :: 16
TE_CLOSURE1  :: 17
TE_CLOSURE2  :: 18
TE_CLOSURE3  :: 19
TE_CLOSURE4  :: 20
TE_CLOSURE5  :: 21
TE_CLOSURE6  :: 22
TE_CLOSURE7  :: 23
TE_FLAG_PURE :: 32

te_variable :: struct {
	name:     cstring,
	address:  rawptr,
	type:     i32,
	_context: rawptr,
}

foreign import lib "tinyexpr.a"
_ :: lib

@(default_calling_convention="c")
foreign lib {
	/* Parses the input expression, evaluates it, and frees it. */
	/* Returns NaN on error. */
	te_interp :: proc(expression: cstring, error: ^i32) -> f64 ---

	/* Parses the input expression and binds variables. */
	/* Returns NULL on error. */
	te_compile :: proc(expression: cstring, variables: ^te_variable, var_count: i32, error: ^i32) -> ^te_expr ---

	/* Evaluates the expression. */
	te_eval :: proc(n: ^te_expr) -> f64 ---

	/* Prints debugging information on the syntax tree. */
	te_print :: proc(n: ^te_expr) ---

	/* Frees the expression. */
	/* This is safe to call on NULL pointers. */
	te_free :: proc(n: ^te_expr) ---
}

