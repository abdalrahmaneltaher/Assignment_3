module SEL(d,clk,en,aln,adn,sln,sd,lat,q_ff,q_latch);
input d,clk,en,aln,adn,sln,sd,lat;
output reg q_ff,q_latch;
always @(*) begin
    if(~aln) begin
      q_latch<=~adn;
    end    
    else begin
        if (~lat) begin
            if(clk) begin
                if(en)begin
                    if(~sln)
                        q_latch<=sd;
                    else
                        q_latch<=d;    
                end
            end
        end 
    end
end   
always @(posedge clk or negedge aln ) begin
    if(~aln) 
        q_ff<=~adn;
    else begin
        if(en) begin 
            if(~sln)
                q_ff<=sd;
            else
                 q_ff<=d;
                end
            end
    end  
endmodule
