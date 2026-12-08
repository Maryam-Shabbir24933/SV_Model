
module tb;

//====================================
// INTERFACES
//====================================
//master
axi_if m0();
axi_if m1();
axi_if m2();
axi_if m3();
//slave
axi_if s0();
axi_if s1();
axi_if s2();
axi_if s3();
//crrossbar
crossbar cb[0:3];
//
id_tracker  track[0:3];
//response handler
response_handler rh[0:3];


//====================================
// DECODER
//====================================

addr_decoder aw_dec[0:3];
addr_decoder ar_dec[0:3];

//====================================
// ARBITRER
//====================================
arbitrer aw_arb[0:3];
arbitrer ar_arb[0:3];


//====================================
// ADDRESS AND REQUEST SIGNALS
//====================================

logic [31:0] aw_addr[0:3];
logic [31:0] ar_addr[0:3];

logic [3:0] aw_req;
logic [3:0] ar_req;

logic [1:0] aw_slave_sel[0:3];
logic [1:0] ar_slave_sel[0:3];

logic [3:0] aw_grant[0:3];
logic [3:0] ar_grant[0:3];


initial begin

//====================================
// OBJECTS
//====================================

for (int i = 0; i < 4; i++) begin
aw_dec[i] = new();
ar_dec[i] = new();

aw_arb[i] = new();
ar_arb[i] = new();

aw_grant[i] = 0;
ar_grant[i] = 0;

track[i] = new();

end

cb[0] = new(m0, m1, m2, m3, s0);
cb[1] = new(m0, m1, m2, m3, s1);
cb[2] = new(m0, m1, m2, m3, s2);
cb[3] = new(m0, m1, m2, m3, s3);

rh[0] = new(m0, m1, m2, m3, s0, track[0]);
rh[1] = new(m0, m1, m2, m3, s1, track[1]);
rh[2] = new(m0, m1, m2, m3, s2, track[2]);
rh[3] = new(m0, m1, m2, m3, s3, track[3]);


//====================================
// INITIALIZE
//====================================

aw_req = 4'b1111;
ar_req = 4'b1111;


// M0 -> S0
// M1 -> S0
// M2 -> S2
// M3 -> S3

aw_addr[0] = 32'h00000001;
aw_addr[1] = 32'h10000001;
aw_addr[2] = 32'h40000001;
aw_addr[3] = 32'h60000001;

ar_addr[0] = 32'h00000010;
ar_addr[1] = 32'h10000010;
ar_addr[2] = 32'h40000010;
ar_addr[3] = 32'h60000010;




//====================================
// INITIALIZE MASTER INTERFACES
//====================================

// MASTER 0

m0.aw_valid = aw_req[0];
m0.aw_id = 0;
m0.aw_addr = aw_addr[0];
m0.aw_len = 0;
m0.aw_burst = 1;
m0.aw_lock = 0;
m0.aw_cache = 0;
m0.aw_prot = 0;

m0.w_valid = 1;
m0.w_data = 32'hAABB0000;
m0.w_strb = 4'hF;
m0.w_last = 1;

m0.ar_valid = ar_req[0];
m0.ar_id = 0;
m0.ar_addr = ar_addr[0];
m0.ar_len = 0;
m0.ar_burst = 1;
m0.ar_lock = 0;
m0.ar_cache = 0;
m0.ar_prot = 0;

m0.b_ready = 1;
m0.r_ready = 1;


// MASTER 1

m1.aw_valid = aw_req[1];
m1.aw_id = 2;
m1.aw_addr = aw_addr[1];
m1.aw_len = 0;
m1.aw_burst = 1;
m1.aw_lock = 0;
m1.aw_cache = 0;
m1.aw_prot = 0;

m1.w_valid = 1;
m1.w_data = 32'hAABB0001;
m1.w_strb = 4'hF;
m1.w_last = 1;

m1.ar_valid = ar_req[1];
m1.ar_id = 1;
m1.ar_addr = ar_addr[1];
m1.ar_len = 0;
m1.ar_burst = 1;
m1.ar_lock = 0;
m1.ar_cache = 0;
m1.ar_prot = 0;

m1.b_ready = 1;
m1.r_ready = 1;


// MASTER 2

m2.aw_valid = aw_req[2];
m2.aw_id = 3;
m2.aw_addr = aw_addr[2];
m2.aw_len = 0;
m2.aw_burst = 1;
m2.aw_lock = 0;
m2.aw_cache = 0;
m2.aw_prot = 0;

m2.w_valid = 1;
m2.w_data = 32'hAABB0002;
m2.w_strb = 4'hF;
m2.w_last = 1;

m2.ar_valid = ar_req[2];
m2.ar_id = 2;
m2.ar_addr = ar_addr[2];
m2.ar_len = 0;
m2.ar_burst = 1;
m2.ar_lock = 0;
m2.ar_cache = 0;
m2.ar_prot = 0;

m2.b_ready = 1;
m2.r_ready = 1;


// MASTER 3

m3.aw_valid = aw_req[3];
m3.aw_id = 4;
m3.aw_addr = aw_addr[3];
m3.aw_len = 0;
m3.aw_burst = 1;
m3.aw_lock = 0;
m3.aw_cache = 0;
m3.aw_prot = 0;

m3.w_valid = 1;
m3.w_data = 32'hAABB0003;
m3.w_strb = 4'hF;
m3.w_last = 1;

m3.ar_valid = ar_req[3];
m3.ar_id = 3;
m3.ar_addr = ar_addr[3];
m3.ar_len = 0;
m3.ar_burst = 1;
m3.ar_lock = 0;
m3.ar_cache = 0;
m3.ar_prot = 0;

m3.b_ready = 1;
m3.r_ready = 1;


/// SLAVE INPUTS 

s0.aw_ready = 1;
s0.w_ready = 1;
s0.ar_ready = 1;

s1.aw_ready = 1;
s1.w_ready = 1;
s1.ar_ready = 1;

s2.aw_ready = 1;
s2.w_ready = 1;
s2.ar_ready = 1;

s3.aw_ready = 1;
s3.w_ready = 1;
s3.ar_ready = 1;

s0.b_id = 0;
s1.b_id = 2;
s2.b_id= 3;
s3.b_id = 4;


//====================================
// ADDRESS DECODING
//====================================
// 4 ADDRESS DECODERS FOR AW
// 4 ADDRESS DECODERS FOR AR
for (int i = 0; i < 4; i++) begin
aw_slave_sel[i] = aw_dec[i].decode(aw_addr[i]);
ar_slave_sel[i] = ar_dec[i].decode(ar_addr[i]);
end


//====================================
// AW ARBITRATION
//====================================
// 4 
for (int s = 0; s < 4; s++) begin
aw_grant[s] = aw_arb[s].arbitrate(aw_req, aw_slave_sel, s);
ar_grant[s] = ar_arb[s].arbitrate(ar_req, ar_slave_sel, s);
end


//====================================
// DISPLAY ARBITRATION RESULTS
//====================================

$display("\n========== AW ARBITRATION ==========");

for (int s = 0; s < 4; s++) begin
$display("Slave %0d AW Grant = %b", s, aw_grant[s]);
end

$display("\n========== AR ARBITRATION ==========");

for (int s = 0; s < 4; s++) begin
$display("Slave %0d AR Grant = %b", s, ar_grant[s]);
end


// INITIALIZING MASTER INPUTS 

m0.aw_ready = 0;
m0.w_ready = 0;
m0.ar_ready = 0;

m1.aw_ready = 0;
m1.w_ready = 0;
m1.ar_ready = 0;

m2.aw_ready = 0;
m2.w_ready = 0;
m2.ar_ready = 0;

m3.aw_ready = 0;
m3.w_ready = 0;
m3.ar_ready = 0;


s0.b_id = 4'b0100;
s1.b_id =4'b0010;
s2.b_id = 4'b0011;
s3.b_id = 4'b0100;



//====================================
// CROSSBAR AW AND AR ROUTING
//====================================
for (int s = 0; s <4; s++) begin
cb[s].route_aw(aw_grant[s]);
cb[s].route_ar(ar_grant[s]);
end


//====================================
// CHECK AW AND AR HANDSHAKES
//====================================

for (int s = 0; s <4; s++) begin
cb[s].update_aw();
cb[s].update_ar();
end


//====================================
// W CHANNEL ROUTING
//====================================
for (int s = 0; s <4; s++) begin
cb[s].route_w(cb[s].wr_owner);
end


//====================================
// UPDATE W COMPLETION
//====================================

for (int s = 0; s < 4; s++) begin
cb[s].update_w();
end

//====================================


//====================================
// DISPLAY CROSSBAR AW ROUTING
//====================================

$display("\n========== CROSSBAR AW ROUTING ==========");

$display("Slave 0 : AWVALID=%0b AWADDR=%h WROwner=%0d", s0.aw_valid, s0.aw_addr, cb[0].wr_owner);
$display("Slave 1 : AWVALID=%0b AWADDR=%h WROwner=%0d", s1.aw_valid, s1.aw_addr, cb[1].wr_owner);
$display("Slave 2 : AWVALID=%0b AWADDR=%h WROwner=%0d", s2.aw_valid, s2.aw_addr, cb[2].wr_owner);
$display("Slave 3 : AWVALID=%0b AWADDR=%h WROwner=%0d", s3.aw_valid, s3.aw_addr, cb[3].wr_owner);


//======================================
// DISPLAY CROSSBAR AR ROUTING
//====================================

$display("\n========== CROSSBAR AR ROUTING ==========");

$display("Slave 0 : ARVALID=%0b ARADDR=%h RDOwner=%0d", s0.ar_valid, s0.ar_addr, cb[0].rd_owner);
$display("Slave 1 : ARVALID=%0b ARADDR=%h RDOwner=%0d", s1.ar_valid, s1.ar_addr, cb[1].rd_owner);
$display("Slave 2 : ARVALID=%0b ARADDR=%h RDOwner=%0d", s2.ar_valid, s2.ar_addr, cb[2].rd_owner);
$display("Slave 3 : ARVALID=%0b ARADDR=%h RDOwner=%0d", s3.ar_valid, s3.ar_addr, cb[3].rd_owner);


//====================================
// DISPLAY CROSSBAR W ROUTING
//====================================

$display("\n=============== CROSSBAR W ROUTING ==============");

$display("Slave 0 : WVALID=%0b WDATA=%h W_DONE=%0b", s0.w_valid, s0.w_data, cb[0].w_done);
$display("Slave 1 : WVALID=%0b WDATA=%h W_DONE=%0b", s1.w_valid, s1.w_data, cb[1].w_done);
$display("Slave 2 : WVALID=%0b WDATA=%h W_DONE=%0b", s2.w_valid, s2.w_data, cb[2].w_done);
$display("Slave 3 : WVALID=%0b WDATA=%h W_DONE=%0b", s3.w_valid, s3.w_data, cb[3].w_done);

//=======================================
// ADD ID AND MASTER IN ID TRACKER
//=======================================

track[0].add_write(m0.aw_id, cb[0].wr_owner);
track[0].add_read(m0.ar_id, cb[0].rd_owner);

track[1].add_write(m1.aw_id, cb[1].wr_owner);
track[1].add_read(m1.ar_id, cb[1].rd_owner);

track[0].add_write(m2.aw_id, cb[2].wr_owner);
track[0].add_read(m2.ar_id, cb[2].rd_owner);

track[0].add_write(m3.aw_id, cb[3].wr_owner);
track[0].add_read(m3.ar_id, cb[3].rd_owner);


///response handler compare the id with slave returned id and route 

rh[0].route_b(s0.b_id);
rh[0].route_r(s0.r_id);

rh[1].route_b(s1.b_id);
rh[1].route_r(s1.r_id);

rh[2].route_b(s2.b_id);
rh[2].route_r(s2.r_id);

rh[3].route_b(s3.b_id);
rh[3].route_r(s3.r_id);



//====================================
// DISPLAY RESPONSE HANDLER ROUTING
//====================================

$display("\n==================== RESPONSE HANDLER B ROUTING ==================");

$display("MASTER 0 : B_ID=%0b B_RESP=%h B_VALID=%0d", m0.b_id, m0.b_resp, m0.b_valid);
$display("MASTER 1 : B_ID=%0b B_RESP=%h B_VALID=%0d", m1.b_id, m1.b_resp, m1.b_valid);
$display("MASTER 2 : B_ID=%0b B_RESP=%h B_VALID=%0d", m2.b_id, m2.b_resp, m2.b_valid);
$display("MASTER 3 : B_ID=%0b B_RESP=%h B_VALID=%0d", m3.b_id, m3.b_resp, m3.b_valid);

//update - DELECTE FIFO ENTRY
for( int i=0; i<4; i++) begin
rh[i].update_b();
rh[i].update_r();
end


$display("\nSimulation completed.");

$finish;

end

endmodule
