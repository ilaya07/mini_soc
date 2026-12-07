
`timescale 1ns/1ps

module mini_soc_tb;

    reg clk;
    reg rst;
    reg alu_sel;
    reg mux_sel;

    wire [1:0] soc_out;

    // Mini SoC instantiation
    mini_soc uut (
        .clk(clk),
        .rst(rst),
        .alu_sel(alu_sel),
        .mux_sel(mux_sel),
        .soc_out(soc_out)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test stimulus
    initial begin

        $dumpfile("mini_soc.vcd");
        $dumpvars(0, mini_soc_tb);

        $monitor("Time=%0t | Reset=%b | Count=%b | ALU=%b | ALU_SEL=%b | MUX_SEL=%b | SOC_OUT=%b",
                 $time, rst, uut.count, uut.alu_out,
                 alu_sel, mux_sel, soc_out);

        // Initial values
        rst = 1;
        alu_sel = 0;
        mux_sel = 0;

        // Apply reset
        #12;
        rst = 0;

        // Counter output selection
        #30;
        mux_sel = 0;

        // ALU addition selection
        #10;
        alu_sel = 0;
        mux_sel = 1;

        // ALU AND selection
        #30;
        alu_sel = 1;
        mux_sel = 1;

        // Select counter output again
        #30;
        mux_sel = 0;

        #20;

        $display("Simulation completed");
        $finish;

    end

endmodule
