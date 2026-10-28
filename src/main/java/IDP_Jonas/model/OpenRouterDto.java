package IDP_Jonas.model;

import java.util.List;

public class OpenRouterDto {
    public record Message(String role, String content) {}

    public record Request(String model, List<Message> messages, double temperature) {}

    public record Response(List<Choice> choices) {}

    public record Choice(Message message) {}
}
