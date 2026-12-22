
module tb_alu;

reg [3:0] A, B;
reg [2:0] OP;

wire [3:0] alu_output;
wire Carry;

alu dut (
    .A(A),
    .B(B),
    .OP(OP),
    .alu_output(alu_output),
    .Carry(Carry)
   
);

initial begin
    $dumpfile("tb_alu.vcd");
    $dumpvars(0, tb_alu);

    $monitor("A=%b B=%b OP=%b RESULT=%b CARRY=%b ",
              A, B, OP, alu_output, Carry);

    A = 4'b0101;
    B = 4'b0011;

    OP = 3'b000; #10; // ADD
    OP = 3'b001; #10; // SUB
    OP = 3'b010; #10; // AND
    OP = 3'b011; #10; // OR
    OP = 3'b100; #10; // XOR
    OP = 3'b101; #10; // NOT
    OP = 3'b110; #10; // SLL
    OP = 3'b111; #10; // SRL

    
    A = 4'b1111;
    B = 4'b0001;
    OP = 3'b000; #10;

    
    A = 4'b0101;
    B = 4'b0101;
    OP = 3'b001; #10;

    $finish;

end

endmodule
