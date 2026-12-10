module decoder2(input [1:0] p, output [3:0] d);
  wire h,l;
  not (h,p[1]), (l,p[0]);
  and (d[0],h,l), (d[1],h,p[0]), (d[2],p[1],l), (d[3],p[1],p[0]);
endmodule

module preference(input [1:0] p,input b,output f);
wire [3:0] d;
wire nb, t0,t1;
decoder2 dec(p,d);
not (nb,b);
and (t0,d[1],nb), (t1,d[2],b);
or (f,d[0],t0,t1);
endmodule
module fulladder(input a,b,c,output s,k);
assign s=a^b^c; assign k=(a&b)|(c&(a^b));
endmodule
module add6(input [5:0] a,b,output [5:0] s);
wire [6:0] c; assign c[0]=0;
genvar i; generate for(i=0;i<6;i=i+1) begin:g
fulladder f(a[i],b[i],c[i],s[i],c[i+1]); end endgenerate
endmodule
module question(input a,b,input [1:0] pa,pb,input priority_a,priority_b,required_a,required_b,output [1:0] points,output veto);
wire fa,fb,m,p; preference x(pa,b,fa); preference y(pb,a,fb);
assign m=~(a^b)&fa&fb; assign p=priority_a|priority_b;
assign points={m&p,m};
assign veto=(required_a&~fa)|(required_b&~fb)|(pa[1]&pa[0])|(pb[1]&pb[0]);
endmodule
module pair_score16(input [15:0] a,b,active, input [31:0] pa,pb,input [15:0] priority_a,priority_b,required_a,required_b,output [5:0] score,maximum,output eligible);
wire [15:0] veto; wire [5:0] sum[0:16],mx[0:16]; wire [1:0] pts[0:15]; assign sum[0]=0; assign mx[0]=0;
genvar i; generate for(i=0;i<16;i=i+1) begin:g
wire raw_v,p; question q(a[i],b[i],pa[2*i+:2],pb[2*i+:2],priority_a[i],priority_b[i],required_a[i],required_b[i],pts[i],raw_v);
assign veto[i]=active[i]&raw_v; assign p=priority_a[i]|priority_b[i];
add6 ad(sum[i],{4'b0,(pts[i]&{2{active[i]}})},sum[i+1]);
add6 am(mx[i],{4'b0,(p&active[i]),active[i]},mx[i+1]); end endgenerate
assign score=sum[16]; assign maximum=mx[16]; assign eligible=~|veto;
endmodule
module greater6(input [5:0] a,b,output gt);
wire [6:0] e,g; assign e[6]=1; assign g[6]=0;
genvar i; generate for(i=0;i<6;i=i+1) begin:k
assign e[i]=e[i+1]&~(a[i]^b[i]); assign g[i]=g[i+1]|(e[i+1]&a[i]&~b[i]); end endgenerate
assign gt=g[0]; endmodule

// Gate-level enable for the best-match register (external storage).
module winner_enable(input eligible, has_best, gt, output update);
  wire not_gt, allow;
  not (not_gt,gt);
  nand (allow,has_best,not_gt);
  and (update,eligible,allow);
endmodule
