module ripple_down_counter_tb();
reg clk_r_tb,rstn_r_tb;
wire[3:0]out_r_dut;
ripple_down_counter dut(clk_r_tb,rstn_r_tb,out_r_dut);
initial begin
    clk_r_tb=0;
    forever 
    #1 clk_r_tb =~clk_r_tb;
end
initial begin
    rstn_r_tb=0;
    @(negedge clk_r_tb);
    rstn_r_tb=1;
    repeat(100)
    @(negedge clk_r_tb);
    $stop;
end
endmodule
