module tb();
  bit       clk       , 
            reset = '1,
            start;
  wire		done;
  
  parameter NUM_BITS=8;
  parameter NUM_BITS_INST=9;
  
  accum_processor #(.NUM_BITS(NUM_BITS), .NUM_BITS_INST(NUM_BITS_INST)) dut(
    .clk(clk),
    .reset(reset),
    .start(start),
    .done(done)
  );
  
  always begin               // clock 
    #5ns clk = '1;			 
	#5ns clk = '0;
  end

  initial begin
    reset = '1;
    start = '1;
    
    dut.data_mem_inst.data[0] = 8'h00;
    dut.data_mem_inst.data[1] = 8'h00;
    dut.data_mem_inst.data[2] = 8'b00000000;
    dut.data_mem_inst.data[3] = 8'b00000000;
    dut.data_mem_inst.data[4] = 8'b01000000;
    dut.data_mem_inst.data[5] = 8'b0_10000_00;
    dut.data_mem_inst.data[6] = 8'b00000000;
    dut.data_mem_inst.data[7] = 8'b00000000;
    dut.data_mem_inst.data[8] = 8'b00000000;
    dut.data_mem_inst.data[9] = 8'b00000000;
    dut.data_mem_inst.data[10] = 8'b00000000;
    dut.data_mem_inst.data[11] = 8'b00000000;
    dut.data_mem_inst.data[12] = 8'b00000000;
    dut.data_mem_inst.data[13] = 8'b00000000;
    dut.data_mem_inst.data[14] = 8'b00000000;
    dut.data_mem_inst.data[15] = 8'b00000000;
    dut.data_mem_inst.data[16] = 8'b00000000;
    dut.data_mem_inst.data[17] = 8'b00000000;
    dut.data_mem_inst.data[18] = 8'b00000000;
    dut.data_mem_inst.data[19] = 8'b00000000;
    dut.data_mem_inst.data[20] = 8'b00000001;
    dut.data_mem_inst.data[21] = 8'b00000010;
    dut.data_mem_inst.data[22] = 8'b00000100;
    dut.data_mem_inst.data[23] = 8'b00001000;
    dut.data_mem_inst.data[24] = 8'b00010000;
    dut.data_mem_inst.data[25] = 8'b00100000;
    dut.data_mem_inst.data[26] = 8'b01000000;
    dut.data_mem_inst.data[27] = 8'b10000000;
    dut.data_mem_inst.data[28] = 8'b00000000;
    dut.data_mem_inst.data[29] = 8'b00000000;
    dut.data_mem_inst.data[30] = 8'b00000000;
    dut.data_mem_inst.data[31] = 8'b00000000;


    $display("mem[5] = %b", dut.data_mem_inst.data[5]);
    $display("mem[4] = %b", dut.data_mem_inst.data[4]);
    

    #5ns reset = '0;
    #5ns start = '0;
    
    wait(done);
    
    #5ns;
    
    $display("sign bit; mem[15]: %b", dut.data_mem_inst.data[15]);
    $display("shift; mem[16] = %d",dut.data_mem_inst.data[16]);
    //$display("shifted input; mem[1],mem[0]: %b_%b", dut.data_mem_inst.data[1], dut.data_mem_inst.data[0]);
    //$display("i; mem[8]: %d", dut.data_mem_inst.data[8]);
    $display("fix: mem[7].mem[6]: %b_%b", dut.data_mem_inst.data[7], dut.data_mem_inst.data[6]);
    
    #5ns $stop;
  end
endmodule
