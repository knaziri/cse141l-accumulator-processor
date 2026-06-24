`timescale 1ns/1ps

module data_mem_tb;

  parameter NUM_BITS = 8;

  // DUT Inputs
  logic clk, rst;
  logic read_write, write_en;
  logic [NUM_BITS-1:0] data_write;
  logic [4:0] addr;

  // DUT Output
  logic [NUM_BITS-1:0] data_read;

  // Instantiate the DUT
  data_mem #(NUM_BITS) dut (
    .clk(clk),
    .rst(rst),
    .read_write(read_write),
    .write_en(write_en),
    .data_write(data_write),
    .addr(addr),
    .data_read(data_read)
  );

  // Clock generation: 100MHz
  initial clk = 0;
  always #5 clk = ~clk;

  // Test sequence
  initial begin
    $display("Starting testbench for dat_mem...");
    
    // Initialize inputs
    rst = 0;
    read_write = 0;
    write_en = 0;
    data_write = 0;
    addr = 0;

    // Apply reset
    #10;
    rst = 1;

    // Write to a few memory locations
    for (int i = 0; i < 5; i++) begin
      @(posedge clk);
      read_write = 1;       // write mode
      write_en   = 1;       // enable write
      addr       = i;
      data_write = i * 11;
      $display("Writing %0d to addr %0d", data_write, addr);
    end

    // Disable writing
    @(posedge clk);
    write_en = 0;

    // Read from those memory locations
    for (int i = 0; i < 5; i++) begin
      @(posedge clk);
      read_write = 0;       // read mode
      addr = i;
      #1; // tiny delay to see updated combinational output
      $display("Reading from addr %0d: got %0d", addr, data_read);
    end

    // Done
    #20;
    $display("Testbench finished.");
    $finish;
  end

endmodule
