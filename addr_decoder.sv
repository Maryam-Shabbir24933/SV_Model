class addr_decoder;

function automatic logic [1:0] decode( input logic [31:0] address );
decode = address[31:30];
endfunction

endclass
