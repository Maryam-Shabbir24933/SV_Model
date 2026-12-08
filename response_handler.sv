class response_handler;
    virtual interface axi_if.master s_if;
    virtual interface axi_if.slave m_if[4];
// id tracker 
    id_tracker tracker;

    function new(
        virtual interface axi_if.slave m0,
        virtual interface axi_if.slave m1,
        virtual interface axi_if.slave m2,
        virtual interface axi_if.slave m3,
        virtual interface axi_if.master s0,
        id_tracker tracker_handle
    );
        m_if[0] = m0;
        m_if[1] = m1;
        m_if[2] = m2;
        m_if[3] = m3;
        s_if = s0;
        tracker = tracker_handle;   //ASSIGN THE CLASS HANDLE TO CLASS PROPERTY
    endfunction


    // WRITE RESPONSE
    function void route_b(input logic [4:0] b_resp_id);
        int index;
        for (int i = 0; i < 4; i++)
            m_if[i].b_valid = 0;
            s_if.b_ready = 0;
        // find the id return the index at which id is present
           
        index = tracker.find_write(b_resp_id);
        if (s_if.b_valid && index != -1) begin
            m_if[tracker.get_write_owner(index)].b_id = s_if.b_id; // find the respective master nd assign that bid, bresp,
            m_if[tracker.get_write_owner(index)].b_resp = s_if.b_resp;
            m_if[tracker.get_write_owner(index)].b_valid = 1;
            
            s_if.b_ready = m_if[tracker.get_write_owner(index)].b_ready;
            $display("route successful");
        end
    endfunction

    //b handshake - remove from queue 
    function void update_b();
     if (s_if.b_valid && s_if.b_ready)
     tracker.remove_write(tracker.find_write(s_if.b_id));
    endfunction


    // READ RESPONSE
    function void route_r(input logic [4:0] r_resp_id);
        int index;
        for (int i = 0; i < 4; i++)
            m_if[i].r_valid = 0;
        s_if.r_ready = 0;
        index = tracker.find_read(r_resp_id); // find the respective id index of queue
        if (s_if.r_valid && index != -1) begin
            m_if[tracker.get_read_owner(index)].r_id = s_if.r_id;   // return master id and derive that respective master responses
            m_if[tracker.get_read_owner(index)].r_data = s_if.r_data;
           
            m_if[tracker.get_read_owner(index)].r_last = s_if.r_last;
            m_if[tracker.get_read_owner(index)].r_valid = 1;

            s_if.r_ready = m_if[tracker.get_read_owner(index)].r_ready;
        end
    endfunction

// r handshake - remove the id from queue
    function void update_r();
        if (s_if.r_valid && s_if.r_ready && s_if.r_last)
        tracker.remove_read(tracker.find_read(s_if.r_id));
    endfunction

endclass
