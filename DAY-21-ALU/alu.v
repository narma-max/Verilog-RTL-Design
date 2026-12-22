
module alu (
    input [3:0] A,
    input [3:0] B,
    input [2:0] OP,
    output reg [3:0] alu_output,
    output reg Carry
    );

always @(*) begin

    
    alu_output = 4'b0000;
    Carry  = 1'b0;
     case (OP)

        3'b000: begin // Add
            {Carry, alu_output} = {1'b0, A} + {1'b0, B};
        end

        3'b001: begin// Subtract
            alu_output = A - B;
            Carry = (A < B); // Borrow flag
        end

        3'b010: begin// AND
            alu_output = A & B;
        end

        3'b011: begin// OR
            alu_output = A | B;
        end

        3'b100: begin// XOR
            alu_output = A ^ B;
        end

        3'b101: begin// NOT
            alu_output = ~A;
        end

        3'b110: begin // Shift Left Logic
            alu_output = A << B[1:0];
        end

        3'b111: begin// Shift Right Logical
            alu_output = A >> B[1:0];
        end

        default: begin
            alu_output = 4'b0000;
            Carry = 1'b0;
        end

    endcase

end

endmodule
