module product_selector_tb;

reg  [7:1] p;
wire [2:0] product_id;
wire [6:0] price;


product_selector tb(
    .p(p),
    .product_id(product_id)
);


rom tb2(
    .product_id(product_id),
    .price(price)
);

initial
begin

    p = 7'b0000000;
    #10;

    p = 7'b0000001;
    #10;

    p = 7'b0000010;
    #10;

    p = 7'b0000100;
    #10;

    p = 7'b0001000;
    #10;

    p = 7'b0010000;
    #10;

    p = 7'b0100000;
    #10;

    p = 7'b1000000;
    #10;

    p = 7'b0000011;
    #10;

    p = 7'b0100100;
    #10;

    p = 7'b1111111;
    #10;

    p = 7'b0000000;
    #10;

    $finish;

end

endmodule