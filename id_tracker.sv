class id_tracker;

    // WRITE transaction queue
    logic [3:0] wr_id_q[$]; // queue to store the write id 
    int  wr_owner_q[$];

    // READ transaction queue
    logic [3:0] rd_id_q[$]; //queue to store read id and respective master
    int         rd_owner_q[$];



function void add_write(
    input logic [3:0] id,
    input int owner
);

    wr_id_q.push_back(id);
    wr_owner_q.push_back(owner);

endfunction



    function void add_read(
        input logic [3:0] id,
        input int owner
    );
        rd_id_q.push_back(id);
        rd_owner_q.push_back(owner);
    endfunction


    
    function int find_write(input logic [3:0] id);
        for (int i = 0; i < wr_id_q.size(); i++) begin
            if (wr_id_q[i] == id)
            $display(" finding...");
            $display(" input is :%od", id);
                return i;
        end
    endfunction


    // --------------------------------
    // FIND READ ID
    // --------------------------------
    function int find_read(input logic [3:0] id);
        for (int i = 0; i < rd_id_q.size(); i++) begin
            if (rd_id_q[i] == id)
                return i;
        end
        return -1;
    endfunction


    // --------------------------------
    // GET WRITE OWNER
    // --------------------------------
    function int get_write_owner(input int index);
        return wr_owner_q[index];
    endfunction


    // --------------------------------
    // GET READ OWNER
    // --------------------------------
    function int get_read_owner(input int index);
        return rd_owner_q[index];
    endfunction


    // --------------------------------
    // REMOVE COMPLETED WRITE
    // --------------------------------
    function void remove_write(input int index);
        wr_id_q.delete(index);
        wr_owner_q.delete(index);
    endfunction


    // --------------------------------
    // REMOVE COMPLETED READ
    // --------------------------------
    function void remove_read(input int index);
        rd_id_q.delete(index);
        rd_owner_q.delete(index);
    endfunction

endclass
