module BCD_up_count_tb();
reg clk_tb,rst_tb,clk_div10_out_expect;
reg [3:0] count_expect;
wire clk_div10_out_dut;
wire [3:0]count_dut;
BCD_up_count dut (clk_tb,rst_tb,clk_div10_out_dut,count_dut);
initial begin
    clk_tb=0;
    forever 
    #1 clk_tb=~clk_tb;
end
initial begin
    rst_tb=1;
    clk_div10_out_expect=0;
    count_expect=0;
    @(negedge clk_tb);
    rst_tb = 0;
    repeat(100)begin
        // golden model for counter.;
        if(rst_tb) begin
            count_expect=0;
            clk_div10_out_expect=0;
        end
        else begin
            if(count_expect == 4'b1001)
                count_expect=0;
            else  
                count_expect=count_expect+1;    
        end    
        // golden model for div by 10.
        if(count_expect ==4'b0101 || count_expect ==4'b0000)
                clk_div10_out_expect=~clk_div10_out_expect;
        @(negedge clk_tb);         
         //compare.            
        if(clk_div10_out_dut!=clk_div10_out_expect) begin
            $display("erorrrrrrrrrr!!!!!!!:count=%h",count_expect);
            $stop;
        end
    end
    $stop;
end   
endmodule



