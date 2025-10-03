import random;

obj Game{
    has attempts: int, won : bool = False;

    def play{
        raise NotImplementedError("Subclasses must implement play method");
    }


}

obj GuessTheNumberGame(Game){
    has attempts : int = 10, correct_number: int =random.randint(1,10);

    def play{
        while self.attempts >0{
            guess = input("Enter your guess (1-10): ");
            if guess.isdigit(){
                self.process_guess(int(guess));
                if self.won{
                    break;
                }
            }
            else{
                print('Thats not a valid number! Try again');

            }

        }
        if not self.won{
            print(f"Sorry, you've run out of attempts. The correct number was {self.correct_number}");

        } 
    }

    def process_guess( guess:int){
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

with entry{
    game= GuessTheNumberGame();
    game.play();

}