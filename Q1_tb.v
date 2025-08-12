module dff_tb();
reg d_tb,e_tb,pre_tb,clk_tb,q_expect;
wire q_dut;
dff alu (d_tb,e_tb,pre_tb,clk_tb,q_dut);
initial begin
    clk_tb =0;
    forever 
    #1 clk_tb=~clk_tb; 
end
initial begin
    pre_tb = 0 ;
    e_tb=0;
    d_tb=0;
    q_expect = 0;
    @(negedge clk_tb);
    pre_tb=1;
    e_tb=1;   
    repeat(50) begin
        d_tb=$random;
        if(~pre_tb)
            q_expect<=0;
        else if(e_tb)
            q_expect<=d_tb;
        @(negedge clk_tb);
        if(q_dut!=q_expect) begin
            $display("Error:d=%h,e=%h,pre=%h,clk=%h,q_expect=%h", d_tb,e_tb,pre_tb,clk_tb,q_expect);
            $stop;
        end
    end
    $stop;
end
endmodule
