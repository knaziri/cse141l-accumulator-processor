

module alu #(NUM_BITS = 8)
  (
    input logic[NUM_BITS-1:0] operand_A, operand_B,
    input alu_opcode_t opcode,
    output logic [NUM_BITS-1:0] result
  );
  
  
  always_comb begin
    case (opcode) 
      ALU_ADD: result = operand_A + operand_B;
      
      ALU_SUB: result = operand_A - operand_B;
      
      ALU_AND: result = operand_A & operand_B;
      
      ALU_OR: result = operand_A | operand_B;
      
      ALU_NOT: result = ~operand_A;
      
      ALU_LSL: result = operand_A << operand_B;
      
      ALU_LSR: result = operand_A >> operand_B;
      
      ALU_ASR: result = $signed(operand_A) >>> operand_B;
      
      default: result = 0;
    endcase
    
    //$display("operand_A: %d, operand_B: %d, result: %d", operand_A, operand_B, result);
  end
  
endmodule: alu
