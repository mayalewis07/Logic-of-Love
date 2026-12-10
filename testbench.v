`timescale 1ns/1ps
module testbench;
reg [15:0] a,b,active,wa,wb,ra,rb;
reg [31:0] pa,pb;
wire [5:0] score,maximum; wire eligible;
reg [5:0] x,y; wire [5:0] sum; wire gt;
reg [1:0] p; reg bit_b; wire f;
integer i,j;
reg e,h,g; wire u;
winner_enable win(e,h,g,u);
pair_score16 dut(a,b,active,pa,pb,wa,wb,ra,rb,score,maximum,eligible);
add6 ad(x,y,sum); greater6 cmp(x,y,gt); preference pref(p,bit_b,f);
task check_pair(input [5:0] s,m,input e); begin #1; if(score!==s || maximum!==m || eligible!==e) $fatal(1,"pair mismatch: %d %d %b",score,maximum,eligible); end endtask
initial begin
$dumpfile("logic.vcd"); $dumpvars(0,testbench);
for(i=0;i<64;i=i+1) for(j=0;j<64;j=j+1) begin x=i;y=j;#1;if(sum!==((i+j)&63)||gt!==(i>j)) $fatal(1,"arithmetic"); end
for(i=0;i<4;i=i+1) for(j=0;j<2;j=j+1) begin p=i;bit_b=j;#1;if(f!==((i==0)||(i==1&&j==0)||(i==2&&j==1))) $fatal(1,"preference"); end
for(i=0;i<8;i=i+1) begin {e,h,g}=i; #1; if(u!==(e&(~h|g))) $fatal(1,"winner enable"); end
a=0;b=0;active=16'h00ff;wa=0;wb=0;ra=0;rb=0;pa=0;pb=0;check_pair(8,8,1);
active=16'hffff;wa=16'hffff;check_pair(48,48,1);
b=16'hffff;check_pair(0,48,1);
pa=1;ra=1;check_pair(0,48,0);
pa=3;ra=0;check_pair(0,48,0);
active=16'hfffe;check_pair(0,45,1);
$display("PASS: arithmetic, preference, pair scoring");$finish;
end
endmodule
