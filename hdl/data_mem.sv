module data_mem #(NUM_BITS=8)
  (
    input logic clk, rst,
    input logic read_write, write_en,
    input logic[NUM_BITS-1:0] data_write,
    input logic[4:0] addr,
    output logic[NUM_BITS-1:0] data_read
  );
  
  logic [NUM_BITS-1:0] data[0:31];
  
  
  always_ff @(posedge clk) begin
    /*
    if (!rst) begin
      for (int i = 0; i < 32; i++) begin
        data[i] <= 0;
      end
    end
    */
    if (read_write && write_en) begin
      data[addr] <= data_write;
    end
  end
  
  always_comb begin
    if (!read_write) begin
      data_read = data[addr];
      //$display("data[%d] = %b", addr, data[addr]);
    end
    else begin
      data_read = 8'bz;
    end
  end
  
endmodule: data_mem
