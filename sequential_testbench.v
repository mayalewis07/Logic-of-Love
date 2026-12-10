`timescale 1ns/1ps
module sequential_testbench;
reg clk=0; always #5 clk=~clk;
reg reset=1,start=0,write_en=0,begin_scan=0;
reg [3:0] player_count=4,write_question=0;
reg [15:0] active_mask=1;
reg [2:0] write_player=0;
reg [4:0] response=0;
wire [1:0] state;
wire [2:0] i,j,best_i,best_j;
wire [5:0] best_score,best_max,pairs,score,maximum;
wire has_best,eligible;
sequential_match dut(clk,reset,start,write_en,begin_scan,player_count,active_mask,write_player,write_question,response,state,i,j,best_i,best_j,best_score,best_max,pairs,has_best,score,maximum,eligible);
task tick; begin @(posedge clk); #1; end endtask
task put(input [2:0] p,input [4:0] r); begin write_player=p;response=r;write_en=1;tick;write_en=0;end endtask
initial begin
$dumpfile("sequential.vcd"); $dumpvars(0,sequential_testbench);
tick;reset=0;start=1;tick;start=0;
if(state!==1) $fatal(1,"INPUT transition failed");
// Player 0: no; player 1: yes; players 2 and 3: yes, priority.
put(0,5'b00000);put(1,5'b00001);put(2,5'b01001);put(3,5'b01001);
begin_scan=1;tick;begin_scan=0;
if(state!==2) $fatal(1,"SCAN transition failed");
repeat(6) tick;
if(state!==3 || pairs!==6 || has_best!==1 || best_score!==3 || best_max!==3 || best_i!==1 || best_j!==2) $fatal(1,"Winner or pair count incorrect");
repeat(3) tick;
if(pairs!==6 || best_score!==3) $fatal(1,"DONE retention failed");
reset=1;tick;
if(state!==0 || has_best!==0 || pairs!==0) $fatal(1,"Reset failed");
$display("PASS: sequential states, response storage, pair scan, winner, ties, retention, reset");$finish;
end
initial begin #10000; $fatal(1,"Timeout");end
endmodule
