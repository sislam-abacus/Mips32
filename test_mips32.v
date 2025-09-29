module test_mips32;
  reg clk1, clk2;
  integer k;

  pipe_MIPS32 mips (clk1, clk2);

  initial 
    begin 
      clk1 = 0;
      clk2 = 0;
      repeat (20)
        begin 
          #5 clk1 = 1; #5 clk1 = 0;
          #5 clk1 = 1; #5 clk2 = 0;
        end
    end

  initial
    begin 
      for (k=0; k <31; k=k+1)
        mips.Reg[k] = k;
      mips.Mem[0] = 32'h2801000a;
      mips.Mem[1] = 32'h28020014;
      mips.Mem[2] = 32'h28030019;
      mips.Mem[3] = 32'h0ce77800;
      mips.Mem[4] = 32'h0ce77800;
      mips.Mem[5] = 32'h00222000;
      mips.Mem[6] = 32'h0ce77800;
      mips.Mem[7] = 32'h00832800;
      mips.Mem[8] = 32'hfc000000;

      mips.HALTED = 0; 
      mips.PC = 0;  
      mips.TAKEN_BRANCH = 0; 

      mips.pipeline_stall = 0;   // No stall initially
      mips.forward_A = 2'b00;    // No forwarding for operand A
      mips.forward_B = 2'b00;    // No forwarding for operand B
      #280

      for (k=0; k<6; k=k+1)
        $display("R%1d - %2d, k, mips.Reg[k]);
    end

  initial
    begin 
      $monitor("Time=%ot PC=%0d Stall=%b FwdA=%b FwdB=%b | ID_IR=%h EX_IR=%h", 
                $time, mips.PC, mips.pipeline_stall, 
                mips.forward_A, mips.forward_B,
                mips.IF_ID_IR, mips.ID_EX_IR);
    end
