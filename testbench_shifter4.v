module testbench_shifter4;

reg clk,rst,load,shift_ena;
reg [3:0] inp;
wire [3:0] out;

shifter_sxhma a (.clk(clk),.rst(rst),.load(load),.shift_ena(shift_ena),.inp(inp),.out(out));


initial clk = 0;
always #5 clk = ~clk;

initial begin

        rst = 1;		
        load = 0;
        shift_ena = 0;
        inp = 4'b0000;
        #20;

        rst = 0;
        inp = 4'b1011;

        @(posedge clk);
        load = 1;
        shift_ena = 1;    
        @(posedge clk);
        load = 0;         

        repeat (8) @(posedge clk);

end

endmodule


