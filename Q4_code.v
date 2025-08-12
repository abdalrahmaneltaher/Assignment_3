// one f/f
module DFF(d_ff,rstn_ff,clk_ff,q_ff,qn_ff);
input d_ff,rstn_ff,clk_ff;
output reg q_ff;
output qn_ff;
assign qn_ff=~q_ff;
always @(posedge clk_ff or negedge rstn_ff) begin
    if(~rstn_ff)
        q_ff<=0;
    else 
        q_ff<=d_ff;        
end
endmodule
module ripple_down_counter(clk_r,rstn_r,out_r);
input clk_r,rstn_r;
output [3:0]out_r;
wire [3:0]internal_q ;
DFF ff1(.clk_ff(clk_r),.d_ff(out_r[0]),.rstn_ff(rstn_r),.q_ff(internal_q[0]),.qn_ff(out_r[0]));
DFF ff2(.clk_ff(internal_q[0]),.d_ff(out_r[1]),.rstn_ff(rstn_r),.q_ff(internal_q[1]),.qn_ff(out_r[1]));
DFF ff3(.clk_ff(internal_q[1]),.d_ff(out_r[2]),.rstn_ff(rstn_r),.q_ff(internal_q[2]),.qn_ff(out_r[2]));
DFF ff4(.clk_ff(internal_q[2]),.d_ff(out_r[3]),.rstn_ff(rstn_r),.q_ff(internal_q[3]),.qn_ff(out_r[3]));
endmodule

 