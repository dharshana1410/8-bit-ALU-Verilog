module alu(input [7:0]A,B,input [3:0]alu_sel,output reg [7:0]alu_result,
           output reg zero,output reg negative,output reg carry,
           output reg overflow);
  reg [8:0]temp;
  always @(*) begin
    alu_result=1'b0;
    zero=1'b0;
    negative=1'b0;
    carry=1'b0;
    overflow=1'b0;
    
    case (alu_sel)
      4'b0000:begin
        temp={1'b0,A}+{1'b0,B};
        alu_result=temp[7:0];
        carry=temp[8];
        overflow=(A[7]==B[7])&&(alu_result[7]^A[7]);
      end
      4'b0001:alu_result=A-B;
      4'b0010:alu_result=A*B;
      4'b0011:alu_result=A/B;
      4'b0100:alu_result=A<<1;
      4'b0101:alu_result=A>>1;
      4'b0110:alu_result={A[6:0],A[7]};
      4'b0111:alu_result={A[0],A[7:1]};
      4'b1000:alu_result=A&B;
      4'b1001:alu_result=A|B;
      4'b1010:alu_result=A^B;
      4'b1011:alu_result=~(A|B);
      4'b1100:alu_result=~(A&B);
      4'b1101:alu_result=~(A^B);
      4'b1110:alu_result=(A>B)?8'd1:8'd0;
      4'b1111:alu_result=(A==B)?8'd1:8'd0;
      
      default:alu_result=8'bX;
    endcase
    zero=(alu_result==8'b0)?1'b1:1'b0;
    negative=alu_result[7];
  end
endmodule