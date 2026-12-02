module Display(
    input clk,
    input res,
    input retry,
    input wire [14:0]  GuessResult,
    input wire [24:0]  GuessWord,
    input wire [2:0]   GuessNumber,
    input wire WinCheck,
    input wire LoseCheck,
    input wire DisplayCheck,

    output reg [39:0]  GuessOneWord,
    output reg [14:0]  GuessOneResult,
    output reg [39:0]  GuessTwoWord,
    output reg [14:0]  GuessTwoResult,
    output reg [39:0]  GuessThreeWord,
    output reg [14:0]  GuessThreeResult,
    output reg [39:0]  GuessFourWord,
    output reg [14:0]  GuessFourResult,
    output reg [39:0]  GuessFiveWord,
    output reg [14:0]  GuessFiveResult,
    output reg [39:0]  GuessSixWord,
    output reg [14:0]  GuessSixResult,
    output reg  WinFlag,
    output reg  LoseFlag
    );

    always @(posedge clk or posedge res or posedge retry) begin
        // reset display to 0
        if (res || retry) begin
            GuessOneWord   <= 40'b0100000001000000010000000100000001000000; GuessOneResult <= 15'd0;
            GuessTwoWord   <= 40'b0100000001000000010000000100000001000000; GuessTwoResult <= 15'd0;
            GuessThreeWord   <= 40'b0100000001000000010000000100000001000000; GuessThreeResult <= 15'd0;
            GuessFourWord   <= 40'b0100000001000000010000000100000001000000; GuessFourResult <= 15'd0;
            GuessFiveWord   <= 40'b0100000001000000010000000100000001000000; GuessFiveResult <= 15'd0;
            GuessSixWord   <= 40'b0100000001000000010000000100000001000000; GuessSixResult <= 15'd0;
            WinFlag      <= 1'b0;
            LoseFlag     <= 1'b0;
        end
        else begin
            // edit correct guess word and result based on given guess number
            if (DisplayCheck) begin
                case (GuessNumber)
                    3'b001: begin
                        GuessOneWord[36:32]   <= {3'b011,GuessWord[24:20]};
                        GuessOneWord[28:24]   <= {3'b011,GuessWord[19:15]};
                        GuessOneWord[20:16]   <= {3'b011,GuessWord[14:10]};
                        GuessOneWord[12:8]   <= {3'b011,GuessWord[9:5]};
                        GuessOneWord[4:0]   <= {3'b011,GuessWord[4:0]};
                        GuessOneResult <= GuessResult;
                    end
                    3'b010: begin
                        GuessTwoWord[36:32]   <= {3'b011,GuessWord[24:20]};
                        GuessTwoWord[28:24]   <= {3'b011,GuessWord[19:15]};
                        GuessTwoWord[20:16]   <= {3'b011,GuessWord[14:10]};
                        GuessTwoWord[12:8]   <= {3'b011,GuessWord[9:5]};
                        GuessTwoWord[4:0]   <= {3'b011,GuessWord[4:0]};
                        GuessTwoResult <= GuessResult;
                    end
                    3'b011: begin
                        GuessThreeWord[36:32]   <= {3'b011,GuessWord[24:20]};
                        GuessThreeWord[28:24]   <= {3'b011,GuessWord[19:15]};
                        GuessThreeWord[20:16]   <= {3'b011,GuessWord[14:10]};
                        GuessThreeWord[12:8]   <= {3'b011,GuessWord[9:5]};
                        GuessThreeWord[4:0]   <= {3'b011,GuessWord[4:0]};
                        GuessThreeResult <= GuessResult;
                    end
                    3'b100: begin
                        GuessFourWord[36:32]   <= {3'b011,GuessWord[24:20]};
                        GuessFourWord[28:24]   <= {3'b011,GuessWord[19:15]};
                        GuessFourWord[20:16]   <= {3'b011,GuessWord[14:10]};
                        GuessFourWord[12:8]   <= {3'b011,GuessWord[9:5]};
                        GuessFourWord[4:0]   <= {3'b011,GuessWord[4:0]};
                        GuessFourResult <= GuessResult;
                    end
                    3'b101: begin
                        GuessFiveWord[36:32]   <= {3'b011,GuessWord[24:20]};
                        GuessFiveWord[28:24]   <= {3'b011,GuessWord[19:15]};
                        GuessFiveWord[20:16]   <= {3'b011,GuessWord[14:10]};
                        GuessFiveWord[12:8]   <= {3'b011,GuessWord[9:5]};
                        GuessFiveWord[4:0]   <= {3'b011,GuessWord[4:0]};
                        GuessFiveResult <= GuessResult;
                    end
                    3'b110: begin
                        GuessSixWord[36:32]   <= {3'b011,GuessWord[24:20]};
                        GuessSixWord[28:24]   <= {3'b011,GuessWord[19:15]};
                        GuessSixWord[20:16]   <= {3'b011,GuessWord[14:10]};
                        GuessSixWord[12:8]   <= {3'b011,GuessWord[9:5]};
                        GuessSixWord[4:0]   <= {3'b011,GuessWord[4:0]};
                        GuessSixResult <= GuessResult;
                    end
                    default: begin
                    end
                endcase
            end

        if (WinCheck)
                WinFlag <= 1'b1;
            
        if (LoseCheck)
                LoseFlag <= 1'b1;
        end
    end
endmodule
