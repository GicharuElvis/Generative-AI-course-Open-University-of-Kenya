# python chatboat

# imports
import from byllm { Model }

glob llm =Model(model_name = "gpt-3.5-turbo");

obj chatbot{
    has chat_history : list(str) = [];

}

with entry {
    bot = chatbot;

    # Example conversation
    bot.send_message("Hello, who are you?");
    bot.send_message("Can you tell me a fun fact?");
    bot.send_message("I want to learn Jac programming.");
}
