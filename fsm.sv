`timescale 1ns / 1ps

module fsm(
    input logic clock,
    input logic reset,
    input logic [2:0] etaj_cerut, etaj_curent,
    input logic [1:0] door_cnt_val,
    output logic sus,jos,
    output logic door_cnt_en
);

localparam IDLE = 0;
localparam DOORCLOSE = 1;
localparam MOVEDOWN = 2;
localparam MOVEUP = 3;
localparam DOOROPEN = 4;

logic [2:0] state, state_next;

always_ff @(posedge clock,posedge reset) begin
    if(reset == 1)
        state <= IDLE;
    else
        state <= state_next;
end

always_comb begin
    state_next = state;
    case(state)
        IDLE: begin
              if(etaj_curent!=etaj_cerut) state_next = DOORCLOSE;
            end
        DOORCLOSE: begin
                if(door_cnt_val==3 && etaj_curent>etaj_cerut) state_next = MOVEDOWN;
                 if(door_cnt_val==3 && etaj_curent<etaj_cerut) state_next = MOVEUP;
            end
        MOVEDOWN|MOVEUP: begin
                if(etaj_curent==etaj_cerut) state_next = DOOROPEN;
            end
        DOOROPEN: 
         begin
                if(door_cnt_val==3) state_next = IDLE;
            end
        default: state_next = IDLE;
	endcase
end

assign door_cnt_en   = (state == DOOROPEN | state == DOORCLOSE)  ; 
assign sus   = (state == MOVEUP && etaj_cerut != etaj_curent )  ;
assign jos   = (state == MOVEDOWN && etaj_cerut != etaj_curent )  ;
endmodule
