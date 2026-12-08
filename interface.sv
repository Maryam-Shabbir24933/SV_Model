
interface axi_if;

    // AW CHANNEL
    logic [3:0] aw_id;
    logic [31:0] aw_addr;
    logic [3:0] aw_len;
    logic [1:0] aw_burst;
    logic aw_lock;
    logic [3:0] aw_cache;
    logic [2:0] aw_prot;
    logic aw_valid;
    logic aw_ready;

    // W CHANNEL
    logic [31:0] w_data;
    logic [3:0] w_strb;
    logic w_last;
    logic w_valid;
    logic w_ready;

    // B CHANNEL
    logic [3:0] b_id;
    logic [1:0] b_resp;
    logic b_valid;
    logic b_ready;

    // AR CHANNEL
    logic [3:0] ar_id;
    logic [31:0] ar_addr;
    logic [3:0] ar_len;
    logic [1:0] ar_burst;
    logic ar_lock;
    logic [3:0] ar_cache;
    logic [2:0] ar_prot;
    logic ar_valid;
    logic ar_ready;

    // R CHANNEL
    logic [31:0] r_data;
    logic [3:0] r_id;
    logic r_last;
    logic r_valid;
    logic r_ready;


    // MASTER MODPORT
    modport master(
        output aw_id,
        output aw_addr,
        output aw_len,
        output aw_burst,
        output aw_lock,
        output aw_cache,
        output aw_prot,
        output aw_valid,
        input aw_ready,

        output w_data,
        output w_strb,
        output w_last,
        output w_valid,
        input w_ready,

        input b_id,
        input b_resp,
        input b_valid,
        output b_ready,

        output ar_id,
        output ar_addr,
        output ar_len,
        output ar_burst,
        output ar_lock,
        output ar_cache,
        output ar_prot,
        output ar_valid,
        input ar_ready,

        input r_id,
        input r_data,
        input r_last,
        input r_valid,
        output r_ready
    );


    // SLAVE MODPORT
    modport slave(
        input aw_id,
        input aw_addr,
        input aw_len,
        input aw_burst,
        input aw_lock,
        input aw_cache,
        input aw_prot,
        input aw_valid,
        output aw_ready,

        input w_data,
        input w_strb,
        input w_last,
        input w_valid,
        output w_ready,

        output b_id,
        output b_resp,
        output b_valid,
        input b_ready,

        input ar_id,
        input ar_addr,
        input ar_len,
        input ar_burst,
        input ar_lock,
        input ar_cache,
        input ar_prot,
        input ar_valid,
        output ar_ready,

        output r_id,
        output r_data,
        output r_last,
        output r_valid,
        input r_ready
    );

endinterface
