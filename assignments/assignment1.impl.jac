impl Chatbot:
    # Method to receive user input and generate AI response
    def send_message(user_input):
        # Add user input to history
        self.conversation_history.append(user_input);

        
        response = byLLM(f"The user said: '{user_input}'. Respond politely and helpfully.");
        
        
        self.conversation_history.append(response);

       
        print(response);

        return response;