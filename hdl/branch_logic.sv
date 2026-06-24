module branch_logic
  (
    input logic branch_inst,
    input logic [7:0] accum,
    output logic branch
  );
  always_comb begin
    branch = branch_inst & (~|accum);
  end
endmodule: branch_logic
