`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/01/2025 03:16:22 PM
// Design Name: 
// Module Name: GuessChecker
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


module GuessChecker(
    input clk,
    input res,
    input [24:0] input_guess,
    input [24:0] target_guess,
    output reg [14:0] guess_result,
    output reg DONE, win_flag
    );
    reg [3:0] i ,j, s;
    reg [24:0] temp_result, temp_input_guess, temp_target_guess;
    
    always @(posedge clk or posedge res) begin
        // reset to intial state
        if(res)
            begin
                s <= 3'b000;
                i <= 3'b000;
                j <= 3'b000;
                DONE <= 1'b0;
                win_flag <= 1'b0;
                guess_result <= 15'd0;
                temp_result <= 25'd0;
                temp_input_guess <= 25'd0;
                temp_target_guess <= 25'd0;
            end
        else
            case(s)
                // put input and target guess in temp registers for operation
                3'b000:begin
                    temp_input_guess <= input_guess;
                    temp_target_guess <= target_guess;
                    s <= 3'b001;
                end
            
                // get xor to determine matching letters
                3'b001:begin   
                    temp_result <= temp_input_guess ^ temp_target_guess;      
                    s <= 3'b010;
                end
                
                // set letter as 11111 which corresponds to green if match is found
                3'b010:begin
                    if(temp_result[24:20] == 5'd0)
                        begin
                            temp_input_guess[24:20] <= 5'b11111;
                            temp_target_guess[24:20] <= 5'b11111;
                        end  
                    if(temp_result[19:15] == 5'd0)
                        begin
                            temp_input_guess[19:15] <= 5'b11111;
                            temp_target_guess[19:15] <= 5'b11111;
                        end
                    if(temp_result[14:10] == 5'd0)
                        begin
                            temp_input_guess[14:10] <= 5'b11111;
                            temp_target_guess[14:10] <= 5'b11111;
                        end
                    if(temp_result[9:5] == 5'd0)
                        begin
                            temp_input_guess[9:5] <= 5'b11111;
                            temp_target_guess[9:5] <= 5'b11111;
                        end
                    if(temp_result[4:0] == 5'd0)
                        begin
                            temp_input_guess[4:0] <= 5'b11111;
                            temp_target_guess[4:0] <= 5'b11111;
                        end
                    s <= 3'b011;
                end
        
                // skip if letter is green, check first input letter with first target letter, then shift letters to the left and loop
                3'b011:begin
                    if(temp_input_guess[24:20] == 5'b11111)
                        s <= 3'b101;
                    else
                        begin
                            temp_target_guess <= {temp_target_guess[19:0],temp_target_guess[24:20]};
                            if(temp_target_guess != 5'b11100)
                                temp_result[24:20] <= temp_input_guess[24:20] ^ temp_target_guess[24:20];
                            s <= 3'b100;
                        end
                end
                
                // if letter matches, yellow must be indicated with 11100 to both input and target letters
                3'b100:begin
                    if(temp_result[24:20] == 5'd0)
                        begin
                            temp_input_guess[24:20] <= 5'b11100;
                            temp_target_guess[4:0] <= 5'b11100;
                            temp_result[24:20] <= 5'b11111; 
                        end  
                    else
                    j <= j + 1'b1;
                    if(j >= 3'b100)
                        s <= 3'b101;
                    else
                        s <= 3'b011; 
                end
                   
                // shift input letter to check other input letters, loop is done 5 times for each  
                3'b101:begin
                    j <= 3'b000;
                    temp_input_guess <= {temp_input_guess[19:0],temp_input_guess[24:20]};
                    i <= i + 1'b1;
                    if(i >= 3'b100)
                        s <= 3'b110;
                    else
                        s <= 3'b011; 
                end   
          
                // convert input result to octal format
                3'b110:begin
                    if(temp_input_guess[24:20] == 5'b11111)
                        guess_result[14:12] <= 3'b100;
                    else if(temp_input_guess[24:20] == 5'b11100)
                        guess_result[14:12] <= 3'b010;
                    else
                        guess_result[14:12] <= 3'b001;
                        
                    if(temp_input_guess[19:15] == 5'b11111)
                        guess_result[11:9] <= 3'b100;
                    else if(temp_input_guess[19:15] == 5'b11100)
                        guess_result[11:9] <= 3'b010;
                    else
                        guess_result[11:9] <= 3'b001;
                    
                    if(temp_input_guess[14:10] == 5'b11111)
                        guess_result[8:6] <= 3'b100;
                    else if(temp_input_guess[14:10] == 5'b11100)
                        guess_result[8:6] <= 3'b010;
                    else
                        guess_result[8:6] <= 3'b001;
                    
                    if(temp_input_guess[9:5] == 5'b11111)
                        guess_result[5:3] <= 3'b100;
                    else if(temp_input_guess[9:5] == 5'b11100)
                        guess_result[5:3] <= 3'b010;
                    else
                        guess_result[5:3] <= 3'b001;
                        
                    if(temp_input_guess[4:0] == 5'b11111)
                        guess_result[2:0] <= 3'b100;
                    else if(temp_input_guess[4:0] == 5'b11100)
                        guess_result[2:0] <= 3'b010;
                    else
                        guess_result[2:0] <= 3'b001;
                       
                    DONE <= 1'b1;
                    if(temp_input_guess == 25'b1111111111111111111111111)
                        win_flag <= 1'b1;
                        
                        
                end 
                
                default:begin
                end
                     
            endcase
        
        
    
    end
    
endmodule
