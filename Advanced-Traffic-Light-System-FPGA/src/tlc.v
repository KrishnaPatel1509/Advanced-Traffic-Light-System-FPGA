module tlc(
    input CLOCK_50,
    input rst,
    output reg [2:0] light_M1,
    output reg [2:0] light_MT,
    output reg [2:0] light_M2,
    output reg [2:0] light_S,
    output reg [6:0] HEX0,
    output reg [6:0] HEX1
);

/////////////////////////////////////////////////////
// CLOCK DIVIDER (50MHz -> 1 second)
/////////////////////////////////////////////////////

reg [25:0] div = 0;
reg one_sec = 0;

always @(posedge CLOCK_50) begin
    if (div == 26'd49999999) begin
        div <= 0;
        one_sec <= ~one_sec;
    end else begin
        div <= div + 1;
    end
end

/////////////////////////////////////////////////////
// STATE MACHINE
/////////////////////////////////////////////////////

reg [2:0] state;
reg [4:0] timer;

parameter S1 = 0;
parameter S2 = 1;
parameter S3 = 2;
parameter S4 = 3;
parameter S5 = 4;
parameter S6 = 5;

always @(posedge one_sec) begin
    if (!rst) begin
        state <= S1;
        timer <= 10;
    end else begin
        if (timer == 0) begin
            case (state)
                S1: begin state <= S2; timer <= 3;  end
                S2: begin state <= S3; timer <= 10; end
                S3: begin state <= S4; timer <= 3;  end
                S4: begin state <= S5; timer <= 7;  end
                S5: begin state <= S6; timer <= 3;  end
                S6: begin state <= S1; timer <= 10; end
            endcase
        end else begin
            timer <= timer - 1;
        end
    end
end

/////////////////////////////////////////////////////
// TRAFFIC LIGHT OUTPUT
/////////////////////////////////////////////////////

always @(*) begin
    case (state)
        S1: begin
            light_M1 = 3'b001;
            light_MT = 3'b100;
            light_M2 = 3'b001;
            light_S  = 3'b100;
        end
        S2: begin
            light_M1 = 3'b001;
            light_MT = 3'b100;
            light_M2 = 3'b010;
            light_S  = 3'b100;
        end
        S3: begin
            light_M1 = 3'b001;
            light_MT = 3'b001;
            light_M2 = 3'b100;
            light_S  = 3'b100;
        end
        S4: begin
            light_M1 = 3'b010;
            light_MT = 3'b010;
            light_M2 = 3'b100;
            light_S  = 3'b100;
        end
        S5: begin
            light_M1 = 3'b100;
            light_MT = 3'b100;
            light_M2 = 3'b100;
            light_S  = 3'b001;
        end
        S6: begin
            light_M1 = 3'b100;
            light_MT = 3'b100;
            light_M2 = 3'b100;
            light_S  = 3'b010;
        end
    endcase
end

/////////////////////////////////////////////////////
// SPLIT TIMER INTO TENS AND ONES
/////////////////////////////////////////////////////

wire [3:0] ones;
wire [3:0] tens;

assign ones = timer % 10;
assign tens = timer / 10;

/////////////////////////////////////////////////////
// 7-SEGMENT DECODER
/////////////////////////////////////////////////////

always @(*) begin
    case (ones)
        0: HEX0 = 7'b1000000;
        1: HEX0 = 7'b1111001;
        2: HEX0 = 7'b0100100;
        3: HEX0 = 7'b0110000;
        4: HEX0 = 7'b0011001;
        5: HEX0 = 7'b0010010;
        6: HEX0 = 7'b0000010;
        7: HEX0 = 7'b1111000;
        8: HEX0 = 7'b0000000;
        9: HEX0 = 7'b0010000;
        default: HEX0 = 7'b1111111;
    endcase

    case (tens)
        0: HEX1 = 7'b1000000;
        1: HEX1 = 7'b1111001;
        default: HEX1 = 7'b1111111;
    endcase
end

endmodule
