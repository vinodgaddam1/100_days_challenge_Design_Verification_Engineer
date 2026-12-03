# 🚀 SYSTEMVERILOG REVISION – DAY 1
📚 Topic: Data Types, 2-State vs 4-State, Signed vs Unsigned
Today's goal is to revise the fundamentals of SystemVerilog and prepare for RTL Design & Verification interviews.

1. 🔹 SystemVerilog Data Types
SystemVerilog data types are broadly classified into two categories:
1. 2-State Data Types
2. 4-State Data Types

🟢 2-State Data Types
2-state data types can store only two values:
- 0 → Logic LOW
- 1 → Logic HIGH

NOTE: all 2-state data types it's default value is "0" 


🔴 4-State Data Types
4-state data types can store four values:

| Value | Meaning |
|---|---|
| `0` | Logic LOW |
| `1` | Logic HIGH |
| `X` | Unknown |
| `Z` | High impedance |

NOTE: all 4-state data types it's default value is "X" 


2. 🔹 Signed vs Unsigned
This is one of the most important concepts for RTL design and verification.
🟢 Unsigned
Unsigned numbers represent only non-negative values.

<img width="723" height="147" alt="image" src="https://github.com/user-attachments/assets/b94a4fc2-c94d-497a-9c02-b3219e74ee9c" />

🔴 Signed
Signed numbers represent both positive and negative values.

SystemVerilog generally uses 2's complement representation for signed integral types.

<img width="782" height="137" alt="image" src="https://github.com/user-attachments/assets/56c1801c-e9af-4261-8502-36d115de256b" />

| Feature | Signed | Unsigned |
|---|---|---|
| Positive values | ✅ | ✅ |
| Negative values | ✅ | ❌ |
| Representation | 2's complement | Binary |
| 4-bit range | -8 to +7 | 0 to 15 |

# Complete Integer Data Types Table

<img width="549" height="353" alt="image" src="https://github.com/user-attachments/assets/24101da2-523a-4958-9630-8599cc92bd2a" />


| S.No | Data Type | Size | State | Signed / Unsigned | Default Value |
|---:|---|---:|---|---|---|
| 1 | `bit` | 1 bit | 2-state | Unsigned | 0 |
| 2 | `bit [7:0]` | 8 bits | 2-state | Unsigned | 0 |
| 3 | `byte` | 8 bits | 2-state | Signed | 0 |
| 4 | `shortint` | 16 bits | 2-state | Signed | 0 |
| 5 | `int` | 32 bits | 2-state | Signed | 0 |
| 6 | `longint` | 64 bits | 2-state | Signed | 0 |
| 7 | `logic` | 1 bit | 4-state | Unsigned | X |
| 8 | `logic [7:0]` | 8 bits | 4-state | Unsigned | X |
| 9 | `reg` | 1 bit | 4-state | Unsigned | X |
| 10 | `integer` | 32 bits | 4-state | Signed | X |
| 11 | `time` | 64 bits | 4-state | Unsigned | X |

Real Data Types:
| S.No | Data Type | Size | Category | Example |
|---:|---|---:|---|---|
| 1 | `shortreal` | 32 bits | Floating-point | 10.5 |
| 2 | `real` | 64 bits | Floating-point | 25.75 |
| 3 | `realtime` | 64 bits | Real-valued time | 12.5 |


4. 🔥 Important Interview Questions
Try answering these without looking at the answers.

Q1. What is the difference between bit and logic?

Ans: "bit" is stored one-bit and it is a unsigned values and it is a 2-state  data_type default value is "0" . logic is stored one-bit and it is a logic is a unsigned values and it is a 4-state data_type default value is "X".

Q2. What is the difference between int and integer?

Ans:"int" is stored 32-bit and it is a signed values and it is a 2-state  data_type default value is "0" . interger is stored 32-bit and it is a l is a unsigned values and it is a 4-state data_type default value is "X".

Q3. What is the output?

     logic [3:0] a = 4'b1111;
     logic signed [3:0] b = 4'b1111;

    initial begin
     $display("%0d", a);
     $display("%0d", b);
    end

output: 
a=15
b=1
    
Q4. What is the range of a 5-bit signed variable?

-16 to +15

Q5. What is the range of a 6-bit unsigned variable?

0 to 31

Q6. Can bit store X and Z?

NO,bit is a 2-state data type it is store only 0 or 1

Q7. What is the size of real?

the real size is 64

module tb;

  bit a;
  logic b;

  initial begin
    a = 1'bx;
    b = 1'bx;

 $display("a = %b", a);
 $display("b = %b", b);
  end

endmodule


A) a = x, b = x

B) a = 0, b = x   🍿

C) a = 1, b = 0

D) a = 0, b = 0

