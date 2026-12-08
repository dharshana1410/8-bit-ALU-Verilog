module alu_tb;
  reg [7:0]A,B;
  reg [3:0]alu_sel;
  wire [7:0]alu_result;
  wire zero,negative,overflow,carry;
  
  alu uut(
    .A(A),.B(B),.alu_sel(alu_sel),.alu_result(alu_result),
    .zero(zero),.carry(carry),.negative(negative),.overflow(overflow));
  
  initial begin
    $dumpfile("wave.vcd");
	$dumpvars(0, alu_tb);
    $display("Time\tALU_SEL\tA\tB\tRESULT\tZERO\tCARRY\tNEGATIVE\tOVERFLOW");
      $monitor("%0t\t%b\t%d\t%d\t%d\t%b\t%b\t%b\t%b",$time,alu_sel,A,B,alu_result,zero,carry,negative,overflow);
    
    // --- TEST 1: Normal Addition ---
     A = 8'd10; B = 8'd20; alu_sel = 4'b0000; #10;
    
    // --- TEST 2: Unsigned Carry (Overflow past 255) ---
    A = 8'd200; B = 8'd100; alu_sel = 4'b0000; #10;
    
    // --- TEST 3: Signed Overflow ---
    A = 8'd100; B = 8'd100; alu_sel = 4'b0000; #10;

    // --- TEST 4: Subtraction causing a Zero Flag ---
    A = 8'd50; B = 8'd50; alu_sel = 4'b0001; #10;

    // --- TEST 5: Subtraction causing a Negative Flag ---
    A = 8'd10; B = 8'd20; alu_sel = 4'b0001; #10;

    // --- TEST 6: Equality Check (A == B) ---
    A = 8'd30; B = 8'd30; alu_sel = 4'b1111; #10;

    // --- TEST 7: Greater Than Check (A > B) ---
    A = 8'd50; B = 8'd10; alu_sel = 4'b1110; #10;

    // --- TEST 8: Bitwise AND ---
    // A = 10101010 (170), B = 11001100 (204) -> Result = 10001000 (136)
    A = 8'b10101010; B = 8'b11001100; alu_sel = 4'b1000; #10;

    // --- TEST 9: Bitwise OR ---
    // Result = 11101110 (238)
    A = 8'b10101010; B = 8'b11001100; alu_sel = 4'b1001; #10;

    // --- TEST 10: Rotate Left ---
    // A = 10000001 (129) -> Rotated Left = 00000011 (3)
    A = 8'b10000001; B = 8'd0; alu_sel = 4'b0110; #10;
    $finish;
  end
endmodule