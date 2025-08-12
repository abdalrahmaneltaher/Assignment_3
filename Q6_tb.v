module SEL_tb();
reg d_tb,clk_tb,en_tb,aln_tb,adn_tb,sln_tb,sd_tb,lat_tb;
wire q_ff_dut,q_latch_dut;
SEL dut(d_tb,clk_tb,en_tb,aln_tb,adn_tb,sln_tb,sd_tb,lat_tb,q_ff_dut,q_latch_dut);
initial begin
    clk_tb=0;
    forever 
    #1 clk_tb=~clk_tb;
end
initial begin
    aln_tb=0;d_tb=0;en_tb=0;aln_tb=0;adn_tb=0;sln_tb=0;sd_tb=0;lat_tb=0;
    @(negedge clk_tb)
    aln_tb=1;
    repeat(50)begin
        d_tb=$random;
        en_tb=$random;
        adn_tb=$random;
        sln_tb=$random;
        sd_tb=$random;
        lat_tb=$random;
        @(negedge clk_tb);
    end
    $stop;
end
endmodule

