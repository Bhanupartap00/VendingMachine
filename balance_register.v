module balance_register(
input clk,
input balance_reset,
input [3:0] coin_value,
output reg [7:0] balance
    );
    
    always @(posedge clk)
    begin
    
    balance <= (balance_reset) ? 0 : balance + coin_value; 
    end
endmodule