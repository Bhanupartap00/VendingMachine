module coin_input_tb();
reg btn1;
reg btn2;
reg btn5;
reg btn10;
wire [3:0] coin_value;

coin_input tb(.btn1(btn1) , .btn2(btn2), .btn5(btn5), .btn10(btn10), .coin_value(coin_value));

initial 
begin
 btn1=0;
 btn2=0;
 btn5=1;
 btn10=0;
 
 #10
 
  btn1=0;
 btn2=1;
 btn5=0;
 btn10=0;
 
 #15
  btn1=1;
 btn2=0;
 btn5=0;
 btn10=0;
 
 #5

  btn1=1;
 btn2=0;
 btn5=1;
 btn10=0;
  
$finish;
end

endmodule
