module combi(
    input clk,
    input res,
    input [7:0] InputFirstLetter, InputSecondLetter, InputThirdLetter, InputFourthLetter, InputFifthLetter,
    input button, set_target, retry,
    output [39:0]  GuessOneWord,
    output [14:0]  GuessOneResult,
    output [39:0]  GuessTwoWord,
    output [14:0]  GuessTwoResult,
    output [39:0]  GuessThreeWord,
    output [14:0]  GuessThreeResult,
    output [39:0]  GuessFourWord,
    output [14:0]  GuessFourResult,
    output [39:0]  GuessFiveWord,
    output [14:0]  GuessFiveResult,
    output [39:0]  GuessSixWord,
    output [14:0]  GuessSixResult,
    output WinFlag,
    output LoseFlag,
    output InvalidFlag
    );
    wire done_bridge, win_bridge, guess_bridge;
    wire [24:0] guess_word, target_word;
    wire [14:0] guess_result;
    wire [2:0] guess_number;
    wire win_output, lose_output, display_output;
    
    
    Controller u1(clk,res,
    InputFirstLetter, InputSecondLetter, InputThirdLetter, InputFourthLetter, InputFifthLetter,
    button, set_target, retry, done_bridge, win_bridge,
    guess_word,target_word,guess_number,
    win_output,lose_output,guess_bridge,display_output,InvalidFlag);
    
    GuessChecker u2(clk,guess_bridge,
    guess_word,target_word,
    guess_result,done_bridge, win_bridge);
    
    Display u3(clk,res,retry,
    guess_result,guess_word,guess_number,
    win_output,lose_output,display_output,
    GuessOneWord, GuessOneResult,
    GuessTwoWord, GuessTwoResult,
    GuessThreeWord, GuessThreeResult,
    GuessFourWord, GuessFourResult,
    GuessFiveWord, GuessFiveResult,
    GuessSixWord, GuessSixResult,
    WinFlag, LoseFlag);
    
endmodule

