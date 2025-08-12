module TFF_tb();
parameter FF_TYPE_tb = "TFF";
reg d_tb,rstn_tb,clk_tb,q_expect,q_bar_expect;
wire q_dut,q_bar_dut;
DFF_and_TFF #(FF_TYPE_tb )dut(d_tb,rstn_tb,clk_tb,q_dut,q_bar_dut);
initial begin
    clk_tb=0;
    forever 
    #1 clk_tb=~clk_tb;
end
initial begin
    rstn_tb=0;
    d_tb=0;
    q_expect=0;
    q_bar_expect=1;
    @(negedge clk_tb);
    rstn_tb = 1 ;
    repeat(50)begin
        d_tb=$random;
        if(~rstn_tb)
            q_expect=0;
        else begin
            if(d_tb)
            q_expect=~q_expect;
        end
        q_bar_expect=~q_expect;    
        @(negedge clk_tb);
        if(q_dut!=q_expect) begin
            $display ("errorrrrr ");
            $stop;
        end            
    end
    $stop;
end
endmodule
