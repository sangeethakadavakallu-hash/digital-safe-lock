module digital_safe_lock(

input clk,
input reset,
input enter,
input [3:0] password,

output reg unlock,
output reg lock,
output reg alarm

);

parameter PASSWORD = 4'b1010;

always @(posedge clk or posedge reset)
begin

if(reset)
begin
    unlock <= 0;
    lock <= 1;
    alarm <= 0;
end

else if(enter)
begin

    if(password == PASSWORD)
    begin
        unlock <= 1;
        lock <= 0;
        alarm <= 0;
    end
    else
    begin
        unlock <= 0;
        lock <= 1;
        alarm <= 1;
    end

end

end

endmodule