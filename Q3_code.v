module BCD_up_count(clk,rst,clk_div10_out,count);
input clk,rst;
output reg clk_div10_out;
output reg [3:0]count ;
always @(posedge clk or posedge rst) begin
    if(rst ) 
        count<=0;
    else begin
        if(count == 4'b1001)
            count<=0;
        else
             count<=count+1;
    end   
end
always @(posedge clk or posedge rst) begin
    if(rst)
        clk_div10_out<=0;
    else begin
        if(count == 4'b0100 || count == 4'b1001)
            clk_div10_out<=~clk_div10_out;      
    end
end
endmodule


