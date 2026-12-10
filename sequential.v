// Clocked controller. Each player bank contains 16 five-bit responses.
module sequential_match(
 input clk,reset,start,write_en,begin_scan,
 input [3:0] player_count,
 input [15:0] active_mask,
 input [2:0] write_player,
 input [3:0] write_question,
 input [4:0] response,
 output reg [1:0] state,
 output reg [2:0] i,j,best_i,best_j,
 output reg [5:0] best_score,best_max,pairs,
 output reg has_best,
 output [5:0] score,maximum,
 output eligible
);
 localparam IDLE=0,INPUT=1,SCAN=2,DONE=3;
 reg [79:0] bank[0:7];
 reg [3:0] n;
 reg [15:0] active;
 wire [79:0] left=bank[i],right=bank[j];
 wire [15:0] a,b,wa,wb,ra,rb;
 wire [31:0] pa,pb;
 wire gt,update;
 genvar k;
 generate for(k=0;k<16;k=k+1) begin: unpack
 assign {ra[k],wa[k],pa[2*k+:2],a[k]}=left[5*k+:5];
 assign {rb[k],wb[k],pb[2*k+:2],b[k]}=right[5*k+:5];
 end endgenerate
 pair_score16 core(a,b,active,pa,pb,wa,wb,ra,rb,score,maximum,eligible);
 greater6 cmp(score,best_score,gt);
 winner_enable win(eligible,has_best,gt,update);
 integer t;
 always @(posedge clk) begin
 if(reset) begin
 state<=IDLE;n<=0;active<=0;i<=0;j<=1;best_i<=0;best_j<=0;
 best_score<=0;best_max<=0;has_best<=0;pairs<=0;
 for(t=0;t<8;t=t+1) bank[t]<=0;
 end else case(state)
 IDLE: if(start && player_count>=2 && player_count<=8) begin
 n<=player_count;active<=active_mask;state<=INPUT;
 end
 INPUT: begin
 if(write_en && write_player<n) bank[write_player][5*write_question+:5]<=response;
 if(begin_scan) begin i<=0;j<=1;state<=SCAN;end
 end
 SCAN: begin
 pairs<=pairs+1'b1;
 if(update) begin best_score<=score;best_max<=maximum;best_i<=i;best_j<=j;has_best<=1;end
 if({1'b0,j}==n-1) begin
 if({1'b0,i}==n-2) state<=DONE;
 else begin i<=i+1'b1;j<=i+2'd2;end
 end else j<=j+1'b1;
 end
 DONE: state<=DONE;
 default: state<=IDLE;
 endcase
 end
endmodule
