module accum_reg #(NUM_BITS=8)
  (
    input logic clk, write_en, rstn, load,
    input logic [NUM_BITS-1:0] in_from_alu, in_from_data_mem,
    output logic [NUM_BITS-1:0] reg_out
  );
  
  logic [NUM_BITS-1:0] reg_val;
  
  always_ff @(posedge clk) begin
    //$display("in_from_alu: %d, in_from_data_mem: %d", in_from_alu, in_from_data_mem);
    //$display("load: %b", load);
    
    //if (!rstn) reg_val <= '0;
    if (write_en) begin
      if (load) begin
        reg_val <= in_from_data_mem;
      end
      else begin
        reg_val <= in_from_alu;
      end
    end
    
    //$display("accum_reg: %d", reg_val);
  end
  
  always_comb begin
    reg_out = reg_val;
    
    
  end
  
endmodule: accum_reg
