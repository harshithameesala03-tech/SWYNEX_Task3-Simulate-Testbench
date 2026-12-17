module testbench;

reg reset, enable, input_a, input_b;
reg expected_output;
wire output_y;

reg [4:0] test_vectors [0:15];

integer i;
integer passed, failed;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    passed = 0;
    failed = 0;

    // 16 practice-data test cases
    test_vectors[0]  = 5'b00000;
    test_vectors[1]  = 5'b00010;
    test_vectors[2]  = 5'b00100;
    test_vectors[3]  = 5'b00110;
    test_vectors[4]  = 5'b01000;
    test_vectors[5]  = 5'b01010;
    test_vectors[6]  = 5'b01100;
    test_vectors[7]  = 5'b01111;
    test_vectors[8]  = 5'b10000;
    test_vectors[9]  = 5'b10010;
    test_vectors[10] = 5'b10100;
    test_vectors[11] = 5'b10110;
    test_vectors[12] = 5'b11000;
    test_vectors[13] = 5'b11010;
    test_vectors[14] = 5'b11100;
    test_vectors[15] = 5'b11110;

    $display("DIGITAL CONTROLLER TESTBENCH");
    $display("----------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b, expected_output}
            = test_vectors[i];

        #10;

        if (output_y === expected_output) begin
            passed = passed + 1;
            $display("T%02d Expected=%b Observed=%b PASS",
                i+1, expected_output, output_y);
        end
        else begin
            failed = failed + 1;
            $display("T%02d Expected=%b Observed=%b FAIL",
                i+1, expected_output, output_y);
        end
    end

    // Missing input validation
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    expected_output = 1'bx;
    #10;

    if (output_y === expected_output) begin
        passed = passed + 1;
        $display("Missing input: PASS");
    end
    else begin
        failed = failed + 1;
        $display("Missing input: FAIL");
    end

    // Constraint validation: Z is not a valid binary input
    reset = 0;
    enable = 1;
    input_a = 1'bz;
    input_b = 1;
    expected_output = 1'bx;
    #10;

    if (output_y === expected_output) begin
        passed = passed + 1;
        $display("Constraint validation: PASS");
    end
    else begin
        failed = failed + 1;
        $display("Constraint validation: FAIL");
    end

    $display("----------------------------");
    $display("Total Tests = 18");
    $display("Passed = %0d", passed);
    $display("Failed = %0d", failed);

    $finish;

end

endmodule