class arbitrer;
    //initializing priority array 
    int pr[4] = '{0, 0, 0, 0};
     //arbitrate 
    function automatic logic [3:0] arbitrate(
        input logic [3:0] req,
        input logic [1:0] slave_sel[4],
        input logic [1:0] slave
    );
        logic [3:0] grant;
        int index;
        grant = 4'b0000;

        // Check masters according to priority
       for (int i = 0; i < 4; i++) begin
        index = (pr[slave] + i) % 4; //start checking from priority master 
        if (req[index] && slave_sel[index] == slave) begin
         grant[index] = 1'b1;
         break;
        end
         end
        return grant;

    endfunction


//update function 
    function void update(
        input logic [3:0] grant,
        input logic [1:0] slave
    );
     for (int i = 0; i < 4; i++) begin
      if (grant[i]) begin
       pr[slave] = (i + 1) % 4;  //update priority for every grant 
       break;
       end
       end

    endfunction
endclass
