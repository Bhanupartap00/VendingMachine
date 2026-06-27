module coin_input(
    
    input wire [4:1] btn,         
    output reg [6:0] coin_value   
);

    always @(*) begin
      
        if(btn[1]) begin
            coin_value = 7'd1;     
        end
        else if(btn[2]) begin
            coin_value = 7'd2;
        end
        else if(btn[3]) begin
            coin_value = 7'd5;
        end
        else if(btn[4]) begin
            coin_value = 7'd10;
        end
        else begin
            coin_value = 7'd0;
        end
    end
    
endmodule 