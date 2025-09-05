module edge_detector
(
input async_clk,
input clk,
output edge_detected
);

logic got_edge;
logic prev_edge;
logic edge_detect;

assign edge_detected = edge_detect;

edge_trap
edge_trap_inst
(
.async_clk(async_clk),
.clk(clk),
.sync_clk(got_edge)
);
always_ff @(posedge clk)
begin
prev_edge <= got_edge;
end
assign edge_detect = (!prev_edge) & got_edge;

endmodule
