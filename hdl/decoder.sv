module decoder
  (
    input logic[3:0] opcode,
    output alu_opcode_t alu_op,
    output logic load, branch, jump, data_read_write, data_write_en, accum_write_en, done
  );
  
  always_comb begin
    case(opcode)
      4'b0000: begin	//load
        alu_op = ALU_ADD;
        load = 1'b1;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
        //$display("inside load");
      end
      
      4'b0001: begin	//store
        alu_op = ALU_ADD;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b1;
        data_write_en = 1'b1;
        accum_write_en = 1'b0;
        done = 1'b0;
        //$display("inside store");
      end
      
      4'b0010: begin	//add
        alu_op = ALU_ADD;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
        //$display("inside add");
      end
      
      4'b0011: begin	//sub
        alu_op = ALU_SUB;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b0100: begin	//and
        alu_op = ALU_AND;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b0101: begin	//or
        alu_op = ALU_OR;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b0110: begin	//not
        alu_op = ALU_NOT;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b0111: begin	//lsl
        alu_op = ALU_LSL;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b1000: begin	//lsr
        alu_op = ALU_LSR;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b1001: begin	//asr
        alu_op = ALU_ASR;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b1;
        done = 1'b0;
      end
      
      4'b1010: begin	//branch
        alu_op = ALU_ADD;
        load = 1'b0;
        branch = 1'b1;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b0;
        done = 1'b0;
      end
      
      //check logic for unconditional jump
      4'b1011: begin	//jump
        alu_op = ALU_ADD;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b1;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b0;
        done = 1'b0;
      end
      
      4'b1100: begin	//halt
        alu_op = ALU_ADD;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b0;
        done = 1'b1;
      end
      
      default: begin
        alu_op = ALU_ADD;
        load = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        data_read_write = 1'b0;
        data_write_en = 1'b0;
        accum_write_en = 1'b0;
        done = 1'b0;
        //$display("inside halt");
      end
    endcase
  end
endmodule: decoder
