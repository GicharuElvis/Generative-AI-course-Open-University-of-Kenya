import random;

class Game{
    def init(self :Game,attempts: int = 10){
        self.attempts = attempts;
        self.won=False;     
    }
    def play(self: Game) {
        raise NotImplementedError("Subclasses must implement play method");

    }

}

    class GuessTheNumberGame(Game){
        has attempts: int = 10, correct_number: int = random.randint(1, 10);

        # play method: accept self and loop until won or out of attempts
        def play(self: GuessTheNumberGame){
            while self.attempts > 0{
                guess = input("Enter your guess (1-10): ");
                if guess.isdigit(){
                    # call the correctly-named method
                    self.process_guess(int(guess));
                    if self.won{
                        break;
                    }
                } else {
                    print('That is not a valid number');
                }
            }

            if not self.won{
                print(f"Sorry, you've run out of attempts. The correct number was {self.correct_number}");
            }
        }

        # process_guess is a class method that checks the guess and updates state
        def process_guess(self: GuessTheNumberGame, guess: int){
            if guess > self.correct_number{
                print("Too high!");
            }
            elif guess < self.correct_number{
                print("Too low!");
            }
            else{
                print("Correct! You've won!");
                self.won = True;
                return;
            }
            self.attempts -= 1;
            print(f"You have {self.attempts} attempts left.");
        }

    }


with entry {
    game = GuessTheNumberGame();
    game.play();
}