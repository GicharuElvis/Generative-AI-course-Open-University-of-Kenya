impl Game.play{
    raise NotImplementedError("Subclasses must implement play method");
}

impl GuessTheNumberGame.play{
    while self.attempts > 0{
        guess = input('Enter your guess (1-10): ');
        if guess.isdigit(){
            self.process_guess(int(guess));
            if self.won{
                break;
            }
            else{
                print('That is not a valid number');
            }
        }
    if not self.won{
        print(f"Sorry, you've run out of attempts. The correct number was {self.correct_number}");
    }

    }

}

impl GuessTheNumberGame.process_guess(guess: int){
    if guess > self.correct_number{
        print("Too high!");
        self.attempts -= 1;
    }
    elif guess < self.correct_number{
        print("Too low!");
        self.attempts -= 1;
    }
    else{
        print("Correct! You've won!");
        self.won = True;
        self.attempts= 0;

        return;
    }
    print(f"You have {self.attempts} attempts left.");
}