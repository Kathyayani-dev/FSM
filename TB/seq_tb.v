# TB code for sequence overlapping
  ...
  module seq_tb;
  reg clk,rst,din;
  wire detect;

  seq_overlapp dut (.clk(clk),
                    .rst(rst),
                    .din(din),
                    .detect(detect));

  always #5 clk = ~clk;

  initial begin
    rst =1;
    clk = 0;

    # 15 rst = 0;

     din = 0;
     din = 1;
     din = 1;
     din = 0;
     din = 1;
     din = 1;
    rst =1;
    #10 rst =0;
      din = 1;
     din = 1;
     din = 1;
     din = 0;
     din = 1;
     din = 1;
    $monitor("din = %0d detect=%0d",din,detect);
    #200;
    $finish;
  end
 endmodule
...
