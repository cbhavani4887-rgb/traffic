module traffic_light_controller (
    input  wire       clk,
    input  wire       rst,

    output reg [2:0]  ns_light,
    output reg [2:0]  ew_light
);

    // Light encoding
    parameter RED    = 3'b100;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b001;

    // States
    parameter NS_GREEN  = 2'b00;
    parameter NS_YELLOW = 2'b01;
    parameter EW_GREEN  = 2'b10;
    parameter EW_YELLOW = 2'b11;

    reg [1:0] state;
    reg [3:0] count;

    // State transition
    always @(posedge clk) begin
        if (rst) begin
            state <= NS_GREEN;
            count <= 0;
        end
        else begin
            case (state)

                NS_GREEN: begin
                    if (count == 4) begin
                        state <= NS_YELLOW;
                        count <= 0;
                    end
                    else
                        count <= count + 1'b1;
                end

                NS_YELLOW: begin
                    if (count == 1) begin
                        state <= EW_GREEN;
                        count <= 0;
                    end
                    else
                        count <= count + 1'b1;
                end

                EW_GREEN: begin
                    if (count == 4) begin
                        state <= EW_YELLOW;
                        count <= 0;
                    end
                    else
                        count <= count + 1'b1;
                end

                EW_YELLOW: begin
                    if (count == 1) begin
                        state <= NS_GREEN;
                        count <= 0;
                    end
                    else
                        count <= count + 1'b1;
                end

                default: begin
                    state <= NS_GREEN;
                    count <= 0;
                end

            endcase
        end
    end

    // Output logic
    always @(*) begin
        ns_light = RED;
        ew_light = RED;

        case (state)

            NS_GREEN: begin
                ns_light = GREEN;
                ew_light = RED;
            end

            NS_YELLOW: begin
                ns_light = YELLOW;
                ew_light = RED;
            end

            EW_GREEN: begin
                ns_light = RED;
                ew_light = GREEN;
            end

            EW_YELLOW: begin
                ns_light = RED;
                ew_light = YELLOW;
            end

            default: begin
                ns_light = RED;
                ew_light = RED;
            end

        endcase
    end

endmodule