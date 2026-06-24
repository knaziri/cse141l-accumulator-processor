module pc_if #(NUM_BITS=9)
  (
    input logic clk,
    input logic reset, start, branch, jump, halt,
    input logic [7:0] branch_offset,
    output logic [NUM_BITS-1:0] pc
  );
  
  logic [NUM_BITS-1:0] pc_val;
  
  always_ff @(posedge clk) begin
    if (reset || start) begin
      pc_val <= '0;
    end
    else if (halt) begin
      pc_val <= pc_val;
    end
    else if (branch || jump) begin
      if (branch_offset[7] == 1) begin
        pc_val <= pc_val - (~{1'b1, branch_offset} + 1);
      end
      else begin
        pc_val <= pc_val + {1'b0, branch_offset};
      end
    end
    else begin
      pc_val <= pc_val + 1;
    end
    //$display("pc = %d", pc_val);
  end
  
  always_comb begin
    pc = pc_val;
  end
  
endmodule: pc_if
