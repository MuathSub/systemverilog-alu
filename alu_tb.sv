module alu_tb;
    logic [7:0] a, b, y;
    logic [2:0] op;
    logic carry, zero;
    int checks = 0;

    alu #(.WIDTH(8)) dut (.*);

    task automatic check(input logic [7:0] x, input logic [7:0] z,
                         input logic [2:0] code, input logic [7:0] expected,
                         input logic expected_carry);
        begin
            a = x; b = z; op = code; #1;
            if (y !== expected || carry !== expected_carry || zero !== (expected == 0))
                $fatal(1, "op=%b a=%h b=%h got y=%h c=%b z=%b", code, x, z, y, carry, zero);
            checks++;
        end
    endtask

    initial begin
        check(8'hFF, 8'h01, 3'b000, 8'h00, 1'b1); // add and carry
        check(8'h09, 8'h03, 3'b000, 8'h0C, 1'b0);
        check(8'h09, 8'h03, 3'b001, 8'h06, 1'b1); // subtract, no borrow
        check(8'h03, 8'h09, 3'b001, 8'hFA, 1'b0); // subtract, borrow
        check(8'hA5, 8'h3C, 3'b010, 8'h24, 1'b0);
        check(8'hA5, 8'h3C, 3'b011, 8'hBD, 1'b0);
        check(8'hA5, 8'h3C, 3'b100, 8'h99, 1'b0);
        check(8'h03, 8'h09, 3'b101, 8'h01, 1'b0);
        check(8'h09, 8'h03, 3'b101, 8'h00, 1'b0);
        check(8'h00, 8'h00, 3'b110, 8'h00, 1'b0); // reserved opcode
        $display("PASS: %0d ALU checks", checks);
        $finish;
    end
endmodule
