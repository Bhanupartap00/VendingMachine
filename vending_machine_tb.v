module vending_machine_tb;

    reg clk;
    reg reset;
    reg [7:1] product_btn;
    reg [4:1] coin;

    wire dispense;
    wire [7:0] change;

    vending_machine_top test (
        .clk(clk),
        .reset(reset),
        .product_btn(product_btn),
        .coin(coin),
        .dispense(dispense),
        .change(change)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        product_btn = 7'b0000000;
        coin = 4'b0000;

        #100;
        reset = 0;
        #20; 
        coin[2] = 1'b1; 
        #20; 

        product_btn[1] = 1'b1;
        #10; 
        product_btn[1] = 1'b0;
        
        #50; 
        coin[4] = 1'b1; 
        #10; 
        coin[4] = 1'b0; 
        #10
        coin[4] = 1'b1; 
        #10; 
        coin[4] = 1'b0;
        
        #20; 
        
        product_btn[3] = 1'b1;
        #10; 
        product_btn[3] = 1'b0; 
        
        #50; 
        coin[2] = 1'b1; 
        #10; 
        coin[2] = 1'b0; 
        
        #20;
        product_btn[5] = 1'b1;
        #10; 
        product_btn[5] = 1'b0; 
        
        #40; 
        coin[3] = 1'b1;
        #10;
        coin[3] = 1'b0;
        
        #20;

        product_btn[5] = 1'b1;
        #10; 
        product_btn[5] = 1'b0; 
        
        #100; 

        $display("Simulation Complete!");
        $finish;
    end

endmodule
