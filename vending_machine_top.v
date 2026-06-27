
module vending_machine_top(
    input wire clk,
    input wire reset,
    input wire [7:1] product_btn,
    input wire [4:1] coin,

    output wire dispense,
    output wire [7:0] change
);

    wire [7:0] w_current_balance;
    wire [2:0] w_product_id;
    wire [7:0] w_product_price;
    wire [6:0] w_coin_value;
    
    wire w_reset_balance; 

    coin_input u_coin_input (
        .btn(coin),
        .coin_value(w_coin_value)
    );

    product_selector pdt_selector (
        .p(product_btn),   
        .product_id(w_product_id)   
    );
    
    rom price_rom (
        .product_id(w_product_id),   
        .price(w_product_price)      
    );
    
    balance_register vending_balance (
        .clk(clk),
        .balance_reset(reset | w_reset_balance), 
        .coin_value(w_coin_value),
        .balance(w_current_balance) 
    );
    
    vending_controller controller (
        .clk(clk),
        .reset(reset),
        
        .product_id(|product_btn),  

        .price({1'b0, w_product_price}),    
        
        .balance(w_current_balance),
        .dispense(dispense),      
        .change(change),         
        .reset_balance(w_reset_balance)  
    );

endmodule