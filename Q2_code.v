module DFF_and_TFF(d,rstn,clk,q,q_bar);
parameter FF_TYPE ="DFF" ;
input d,rstn,clk ;
output reg q;
output q_bar;
assign q_bar =~q;
always @(posedge clk or negedge rstn) begin
    if(~rstn)
        q<=0;
    else if (FF_TYPE == "DFF")
        q<=d;    
    else if (FF_TYPE == "TFF") begin
        if(d)
            q<=~q;
        end      
      
   end
endmodule