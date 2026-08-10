`timescale 1ns/1ps

module digital_safe_lock_tb;

reg clk;
reg reset;
reg enter;
reg [3:0] password;

wire unlock;
wire lock;
wire alarm;

digital_safe_lock DUT(

.clk(clk),
.reset(reset),
.enter(enter),
.password(password),

.unlock(unlock),
.lock(lock),
.alarm(alarm)

);

always #5 clk = ~clk;

initial
begin

clk = 0;
reset = 1;
enter = 0;
password = 4'b0000;

#10;
reset = 0;

$display("----------------------------------------------");
$display("Time Password Unlock Lock Alarm");
$display("----------------------------------------------");

// Correct Password
password = 4'b1010;
enter = 1;
#10;

$display("%0t   %b      %b      %b     %b",
$time,password,unlock,lock,alarm);

// Wrong Password
password = 4'b1100;
#10;

$display("%0t   %b      %b      %b     %b",
$time,password,unlock,lock,alarm);

// Another Wrong Password
password = 4'b0011;
#10;

$display("%0t   %b      %b      %b     %b",
$time,password,unlock,lock,alarm);

$display("----------------------------------------------");

$finish;

end

endmodule