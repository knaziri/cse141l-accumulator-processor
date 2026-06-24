`timescale 1ns/1ps

module alu_tb;

  // Parameters
  parameter NUM_BITS = 8;

  // DUT signals
  logic [NUM_BITS-1:0] operand_A, operand_B;
  logic [NUM_BITS-1:0] result;
  alu_opcode_t opcode;

  // Instantiate DUT
  alu #(.NUM_BITS(NUM_BITS)) dut (
    .operand_A(operand_A),
    .operand_B(operand_B),
    .opcode(opcode),
    .result(result)
  );

  // Task to display results
  task automatic display_result(string op_name);
    #1 $display("OP: %s | A = %0b, B = %0b -> Result = %0b (0x%0h)", 
                op_name, operand_A, operand_B, result, result);
  endtask

  initial begin
    // Test ADD
    operand_A = 8'd10; operand_B = 8'd5; opcode = ALU_ADD;
    #1 display_result("ADD");

    // Test SUB
    operand_A = 8'd10; operand_B = 8'd3; opcode = ALU_SUB;
    #1 display_result("SUB");

    // Test AND
    operand_A = 8'b10101010; operand_B = 8'b11001100; opcode = ALU_AND;
    #1 display_result("AND");

    // Test OR
    operand_A = 8'b10101010; operand_B = 8'b01010101; opcode = ALU_OR;
    #1 display_result("OR");

    // Test NOT
    operand_A = 8'b11110000; operand_B = 0; opcode = ALU_NOT;
    #1 display_result("NOT");

    // Test LSL (<<)
    operand_A = 8'b00001111; operand_B = 2; opcode = ALU_LSL;
    #1 display_result("LSL");

    // Test LSR (>>)
    operand_A = 8'b11110000; operand_B = 2; opcode = ALU_LSR;
    #1 display_result("LSR");

    // Test ASR (>>>)
    operand_A = -8'sd8; operand_B = 2; opcode = ALU_ASR;
    #1 display_result("ASR");

    $finish;
  end

endmodule
