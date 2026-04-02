//freq_div_8//
module freq_di_8(input clk,rst,output  reg clkout);
reg [3:0] count;
always @(posedge clk)
 begin
if(rst)begin
clkout<=0;
count<=0;
end
else 
count=count+1;begin
end
if(count==7)
clkout=~clkout;
end
endmodule

//test_bench//
module tb_freq_di_8;
reg clk,rst;
wire clkout;
freq_di_8 dut(.*);
always #50 clk=~clk;
initial begin
clk=1'b0;
rst=1'b1;
#100 clk=1'b1;rst=1'b0;
end
endmodule



