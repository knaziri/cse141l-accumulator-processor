typedef enum logic [2:0] {
 ALU_ADD = 3'b000,
 ALU_SUB = 3'b001,
 ALU_AND = 3'b010,
 ALU_OR = 3'b011,
 ALU_NOT = 3'b100,
 ALU_LSL = 3'b101,
 ALU_LSR = 3'b110,
 ALU_ASR = 3'b111
} alu_opcode_t;
