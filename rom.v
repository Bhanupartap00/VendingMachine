
module rom(
input [2:0]product_id,
output reg [7:0] price
);


reg [7:0] priceROM[0:7];

initial
begin
     priceROM[0] = 0;
     priceROM[1] = 10;
     priceROM[2] = 15;
     priceROM[3] = 20;
     priceROM[4] = 30;
     priceROM[5] = 50;
     priceROM[6] = 65;
     priceROM[7] = 73;
end

always @(*)
begin
price = priceROM[product_id];
end
endmodule