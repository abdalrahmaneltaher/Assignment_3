module register_tb();
// parameter.
parameter  LOAD_AVALUE_tb = 2,SHIFT_DIRECTION_tb="LEFT" ,LOAD_SVALUE_tb = 4,SHIFT_WIDTH_tb=8;
// input.
reg sclr_tb,sset_tb,shift_in_tb,load_tb,clock_tb,enable_tb,aclr_tb,aset_tb;
reg [SHIFT_WIDTH_tb-1:0] data_tb;
//output of dut.
wire shift_out_dut;
wire [SHIFT_WIDTH_tb-1:0]q_dut;
register #(LOAD_AVALUE_tb,SHIFT_DIRECTION_tb,LOAD_SVALUE_tb,SHIFT_WIDTH_tb)
         dut( sclr_tb,sset_tb,shift_in_tb,load_tb,data_tb,clock_tb,enable_tb,aclr_tb,aset_tb,shift_out_dut,q_dut);
initial begin
    clock_tb=0;
    forever 
    #1 clock_tb=~clock_tb;
end
initial begin
    aclr_tb=1;aset_tb=1;
    repeat (10)begin
        sclr_tb=$random;sset_tb=$random;shift_in_tb=$random;load_tb=$random;data_tb=$random;enable_tb=$random;
        @(negedge clock_tb);
        if(q_dut!=0) begin
            $display("error");
            $stop;
        end
    end
    aclr_tb=0;aset_tb=1;
    repeat (10)begin
        sclr_tb=$random;sset_tb=$random;shift_in_tb=$random;load_tb=$random;data_tb=$random;enable_tb=$random;
        @(negedge clock_tb);
        if(q_dut!=LOAD_AVALUE_tb) begin
            $display("error");
            $stop;
        end
    end
    aset_tb=0;aclr_tb=0;sclr_tb=1;sset_tb=1;
    repeat (10)begin
        shift_in_tb=$random;load_tb=$random;data_tb=$random;enable_tb=$random;
        @(negedge clock_tb);
        if(q_dut!=0) begin
            $display("error");
            $stop;
        end
    end
    aset_tb=0;aclr_tb=0;sclr_tb=0;sset_tb=1;
    repeat (10)begin
        shift_in_tb=$random;load_tb=$random;data_tb=$random;enable_tb=$random;
        @(negedge clock_tb);
        if(q_dut!=LOAD_SVALUE_tb) begin
            $display("error");
            $stop;
        end
    end
    aset_tb=0;aclr_tb=0;sclr_tb=0;sset_tb=0;load_tb=1;
    repeat (10)begin
        shift_in_tb=$random;data_tb=$random;enable_tb=$random;
        @(negedge clock_tb);
        if(q_dut!=data_tb) begin
            $display("error");
            $stop;
        end
    end
    $stop;
end
endmodule
