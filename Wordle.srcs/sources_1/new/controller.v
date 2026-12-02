// Module Name: Controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Controller(
    input clk,
    input res,
    input [7:0] InputFirstLetter, InputSecondLetter, InputThirdLetter, InputFourthLetter, InputFifthLetter,
    input button, set_target, retry_check, done_check, win_check,
    output reg [24:0] output_guess, target_guess,
    output reg [2:0] guess_number,
    output reg win_flag, lose_flag, check_guess, display, invalid_flag
    
    );
    reg [2:0] s;
    
    
    always @(posedge clk or posedge res or posedge retry_check) begin
        // reset to intial values
        if(res)
            begin
                target_guess <= 25'd0;
                output_guess <= 25'd0;
                guess_number <=  3'b000;
                win_flag <=  1'b0;
                lose_flag <=  1'b0;
                invalid_flag <= 1'b0;   
                check_guess <=  1'b0;
                display <=  1'b0;
                s <= 3'd0;
            end
        // reset but target guess is left the same
        else if(retry_check)
            begin
                output_guess <= 25'd0;
                guess_number <=  3'b000;
                win_flag <=  1'b0;
                lose_flag <=  1'b0;
                invalid_flag <= 1'b0;   
                check_guess <=  1'b0;
                display <=  1'b0;
                s <= 3'd0;
            end
        else
            case(s)
            
            // waits for button high before moving to next state, display is reset to avoid duplicate display
            3'b000:begin
                display <= 1'b0;
                if(button)
                    s <= 3'b001;
                else
                    s <= 3'b000;
            end
            
            // check for button low for correct button input, invalid flag is removed from previous invalid guess
            3'b001: begin
                invalid_flag <= 1'b0;   
                if(~button)
                    s <= 3'b010;
                else
                    s <= 3'b001;       
            end
            
            // if letters have correct 3 starting bits for ascii, then word is valid
            // set_target at 1 indicates that target guess would be edited and to go back to first state
            // if set_target is not activiated, output guess would be done
            3'b010: begin
                if(InputFirstLetter[7:5] != 3'b010 ||
                   InputSecondLetter[7:5] != 3'b010 ||
                   InputThirdLetter[7:5] != 3'b010 ||
                   InputFourthLetter[7:5] != 3'b010 ||
                   InputFifthLetter[7:5] != 3'b010)
                    begin
                        invalid_flag <= 1'b1;
                        s <= 3'b000;
                    end
                else
                    begin
                    if(set_target)
                        begin
                            target_guess[24:20] <= InputFirstLetter[4:0];
                            target_guess[19:15] <= InputSecondLetter[4:0];
                            target_guess[14:10] <= InputThirdLetter[4:0];
                            target_guess[9:5] <= InputFourthLetter[4:0];
                            target_guess[4:0] <= InputFifthLetter[4:0];
                             s <= 3'b000;
                        end
                    else
                        begin
                            output_guess[24:20] <= InputFirstLetter[4:0];
                            output_guess[19:15] <= InputSecondLetter[4:0];
                            output_guess[14:10] <= InputThirdLetter[4:0];
                            output_guess[9:5] <= InputFourthLetter[4:0];
                            output_guess[4:0] <= InputFifthLetter[4:0];
                            s <= 3'b011;
                        end    
                    end           
            end
            
            // check_guess is connected to reset pin of guess_checker, so when set to 1 then 0 it will begin operation
            3'b011: begin  
                check_guess <= 1'b1;
                s <= 3'b100;   
            end
            
            // stay in this state until guess_checker is done, account for if win or lose condition is met based on
            // given win flag or guess number, guess number is increment for each done value given
            3'b100: begin
                check_guess <= 1'b0;
                if(done_check)
                    begin
                        s <= 3'b000;
                        guess_number <= guess_number + 1'b1;
                        display <= 1'b1;
                        if(win_check)
                            begin
                                win_flag <= 1'b1;
                                s <= 3'b101;
                            end
                        if(guess_number >= 3'b101)
                            begin
                                lose_flag <= 1'b1;
                                s <= 3'b101;
                            end             
                    end
                else
                    s <= 3'b100;
            end
        
            // stay in this state if win or lose value is reached
            3'b101: begin
                s <= 3'b101;
            end
            
            default: begin
            end
                       
        endcase
            
    end
endmodule
