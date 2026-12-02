// Half-adder using Task and Function
module half_adder_task_function;

    reg a, b;           // Inputs
    reg sum_task, carry_task;
    reg sum_func, carry_func;

    // ---------------- TASK ----------------
    // Tasks can have multiple outputs and can contain timing
    task compute_sum_and_carry;
        input  in_a, in_b;
        output out_sum, out_carry;
        begin
            out_sum   = in_a ^ in_b; // XOR for sum
            out_carry = in_a & in_b; // AND for carry
        end
    endtask

    // ---------------- FUNCTION ----------------
    // Functions return only one value and cannot contain timing
    function automatic bit compute_sum;
        input in_a, in_b;
        begin
            compute_sum = in_a ^ in_b;
        end
    endfunction

    function automatic bit compute_carry;
        input in_a, in_b;
        begin
            compute_carry = in_a & in_b;
        end
    endfunction

    // ---------------- TESTBENCH ----------------
    initial begin
        $display("A B | Sum(Task) Carry(Task) | Sum(Func) Carry(Func)");
        for (integer i = 0; i < 4; i = i + 1) begin
            a = i[1];
            b = i[0];

            // Using Task
            compute_sum_and_carry(a, b, sum_task, carry_task);

            // Using Function
            sum_func   = compute_sum(a, b);
            carry_func = compute_carry(a, b);

            $display("%b %b |     %b         %b     |     %b         %b",
                     a, b, sum_task, carry_task, sum_func, carry_func);
        end
        $finish;
    end

endmodule
