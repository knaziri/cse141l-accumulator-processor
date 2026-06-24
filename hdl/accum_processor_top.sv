`include "alu_opcodes.svh"

module accum_processor #(NUM_BITS=8, NUM_BITS_INST=9)
  (
    input logic clk, start, reset,
    output logic done
  );
  
  wire [8:0] pc_to_inst_mem;
  wire [3:0] inst_mem_to_decoder_op;
  wire [4:0] inst_mem_to_data_mem_addr;
  alu_opcode_t alu_op;
  wire decoder_to_mux_load;
  wire decoder_to_branch;
  wire decoder_to_jump;
  wire decoder_to_data_read_write;
  wire decoder_to_data_write_en;
  wire decoder_to_accum_write_en;
  wire [NUM_BITS-1:0] mux_to_accum;
  wire [NUM_BITS-1:0] accum_out;
  wire [NUM_BITS-1:0] alu_out;
  wire [NUM_BITS-1:0] demux_to_mux;
  wire [NUM_BITS-1:0] data_mem_out;
  wire [NUM_BITS-1:0] demux_to_alu;
  wire branch_logic_to_pc_if;
  
  
  pc_if #(.NUM_BITS(NUM_BITS_INST)) pc_if_inst (
    .clk(clk),
    .reset(reset),
    .start(start),
    .branch(branch_logic_to_pc_if), //output from branch logic module
    .jump(decoder_to_jump),
    .halt(done), //from decoder
    .branch_offset(data_mem_out),
    .pc(pc_to_inst_mem)
  );
  
  branch_logic branch_logic_inst (
    .branch_inst(decoder_to_branch), //from decoder
    .accum(accum_out),
    .branch(branch_logic_to_pc_if)
  );
  
  /*
  adder #(.NUM_BITS(NUM_BITS_INST)) adder_pc_inst (
    .operand_A(pc_out),
    .operand_B(9'b000000100),
    .result(pc_adder_to_branch_mux)
  );
  
  adder #(.NUM_BITS(NUM_BITS_INST)) adder_branch_inst (
    .operand_A(pc_out),
    .operand_B({1'b0, data_mem_to_demux_and_adder}),
    .result(branch_adder_to_branch_mux)
  );
  
  assign branch_logic_to_branch_mux = (~|accum_to_alu_and_data_mem)&decoder_to_branch;
  mux_2_to_1 #(.NUM_BITS(NUM_BITS_INST)) mux_branch_inst (
    .operand_A(pc_adder_to_branch_mux),
    .operand_B(branch_adder_to_branch_mux),
    .s0(branch_logic_to_branch_mux),
    .result(mux_to_pc)
  );
  */
  
  inst_mem inst_mem_inst (
    .pc(pc_to_inst_mem),
    .inst({inst_mem_to_decoder_op, inst_mem_to_data_mem_addr})
  );
  
  decoder decoder_inst (
    .opcode(inst_mem_to_decoder_op),
    .alu_op(alu_op),
    .load(decoder_to_mux_load),
    .branch(decoder_to_branch),
    .jump(decoder_to_jump),
    .data_read_write(decoder_to_data_read_write),
    .data_write_en(decoder_to_data_write_en),
    .accum_write_en(decoder_to_accum_write_en),
    .done
  );
  
  data_mem #(.NUM_BITS(NUM_BITS)) data_mem_inst (
    .clk(clk),
    .rst(reset),
    .read_write(decoder_to_data_read_write),
    .write_en(decoder_to_data_write_en),
    .data_write(accum_out),
    .addr(inst_mem_to_data_mem_addr),
    .data_read(data_mem_out)
  );
  
  /*
  demux_1_to_2 #(.NUM_BITS(NUM_BITS)) demux_from_data_mem_inst (
    .din(data_mem_out),
    .s0(decoder_to_mux_load),
    .y0(demux_to_alu),
    .y1(demux_to_mux)
  );
  */
  
  /*
  mux_2_to_1 #(.NUM_BITS(NUM_BITS)) mux_to_accum_inst (
    .x0(alu_to_mux),
    .x1(data_mem_out),
    .s0(decoder_to_mux_load),
    .y(mux_to_accum)
  );
  */
  
  accum_reg #(.NUM_BITS(NUM_BITS)) accum_reg_inst (
    .clk(clk),
    .write_en(decoder_to_accum_write_en),
    .rstn(reset),
    .load(decoder_to_mux_load),
    .in_from_alu(alu_out),
    .in_from_data_mem(data_mem_out),
    .reg_out(accum_out)
  );
  
  alu #(.NUM_BITS(NUM_BITS)) alu_inst (
    .operand_A(accum_out),
    .operand_B(data_mem_out),
    .opcode(alu_op),
    .result(alu_out)
  );
  
  /*
  logic [3:0] cnt;
  always_ff @(posedge clk) begin
    if (reset) begin
      cnt <= 0;
      done <= 1'b0;

    end
    else if (start) begin
      cnt <= cnt + 1;
    end
    else if (!done) begin
      cnt <= cnt + 1;
      
      if (cnt == 4) begin
        done <= 1'b1;
      end
    end
  end
  */
  
endmodule
