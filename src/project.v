/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_demultiplexor_1a8 (
    input  wire [7:0] ui_in,    // Entradas dedicadas
    output wire [7:0] uo_out,   // Salidas dedicadas
    input  wire [7:0] uio_in,   // IOs: entrada
    output wire [7:0] uio_out,  // IOs: salida
    output wire [7:0] uio_oe,   // IOs: habilitación (1 = salida)
    input  wire       ena,      // siempre 1 cuando el diseño está activo
    input  wire       clk,      // reloj (no se usa)
    input  wire       rst_n     // reset activo en bajo (no se usa)
);

    // Asignación de entradas
    wire       din = ui_in[0];     // Dato de entrada
    wire [2:0] sel = ui_in[3:1];   // Selector (0 a 7)
    wire       en  = ui_in[4];     // Habilitación del demux

    // Lógica combinacional del demux 1:8
    // La salida seleccionada toma el valor de din; las demás quedan en 0
    assign uo_out = (8'b0000_0001 << sel) & {8{din & en}};

    // IOs bidireccionales sin uso
    assign uio_out = 8'b0;
    assign uio_oe  = 8'b0;

    // Evita warnings por señales no usadas
    wire _unused = &{ena, clk, rst_n, uio_in, ui_in[7:5], 1'b0};

endmodule
