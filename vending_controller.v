module vending_controller(

input clk,
input price,
input reset,
input product_id,
input balance,
output reg dispense,
output reg [7:0] change,
output reg reset_balance
);

localparam idle =2'b00;
localparam funds =2'b01;
localparam vend =2'b10;

reg [1:0] current_state,next_state;

always @(posedge clk)
begin

if(reset)
current_state <= idle;
else
current_state <=  next_state;

end

always@(*)
begin

next_state = current_state;
dispense  = 1'b0;
change = 8'd0;
reset_balance = 1'b0;

case (current_state)
    idle:
    begin
    if(product_id)
    next_state = funds;
    end
    funds:
    begin
    
    if(balance>=price)
    begin
    next_state=vend;
    end
    else begin
    next_state = idle;
    end 
    end
    
    vend: 
    begin
    dispense  = 1'b1;
    change = balance -price;
    reset_balance = 1'b1;
    next_state    = idle;
    end

    default: next_state = idle;
    endcase