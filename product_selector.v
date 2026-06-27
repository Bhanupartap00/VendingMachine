module product_selector(

input [7:1] p,
output reg [2:0] product_id
);

   
always @(*)
 begin
 
 if((p[1]+p[2]+p[3]+p[4]+p[5]+p[6]+p[7])>1)
 begin
 product_id=0;
 end
 
else
case(p)
7'b0000001:
begin
product_id=1;
end
7'b0000010:
begin
product_id=2;
end
7'b0000100:
begin
product_id=3;
end
7'b0001000:
begin
product_id=4;
end
7'b0010000:
begin
product_id=5;
end
7'b0100000:
begin
product_id=6;
end
7'b1000000:
begin
product_id=7;
end
default:
begin
product_id=0;
end
endcase
end
endmodule
