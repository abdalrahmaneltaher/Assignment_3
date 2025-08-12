module dff(d,e,pre,clk,q);
input d,e,pre,clk;
output reg q;
always @(posedge clk or negedge pre) begin
    if(~pre)
        q<=0;
    else if(e)
        q<=d;        
end
endmodule
