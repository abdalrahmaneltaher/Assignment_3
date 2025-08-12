module register(sclr,sset,shift_in,load,data,clock,enable,aclr,aset,shift_out,q);
parameter  LOAD_AVALUE = 1,SHIFT_DIRECTION="LEFT" ,LOAD_SVALUE = 1,SHIFT_WIDTH=8;
input sclr,sset,shift_in,load,clock,enable,aclr,aset;
input [SHIFT_WIDTH-1:0] data;
output reg [SHIFT_WIDTH-1:0]q;
output reg shift_out;
always @(posedge clock or posedge aset or posedge aclr) begin
    if(aclr)begin
        q<=0;
        shift_out<=0;
    end
    else if (aset) begin
        q<=LOAD_AVALUE;
    end
    else begin 
        if(enable) begin
            if(sclr)
                q<=0;
            else if(sset)
                q<=LOAD_SVALUE;
            else if(load)
                q<=data;
            else begin
                if(SHIFT_DIRECTION == "LEFT") begin 
                    shift_out<=q[SHIFT_WIDTH-1];
                    q <= {q[SHIFT_WIDTH-2:0],shift_in};
                    
                end
                else if(SHIFT_DIRECTION =="RIGHT") begin
                     shift_out<=q[SHIFT_WIDTH-8]; 
                     q<={shift_in,q[SHIFT_WIDTH-1:1]};     
                end            
            end    
       end
    end
end
endmodule
