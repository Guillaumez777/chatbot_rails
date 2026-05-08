class ChatsController < ApplicationController
  def index
    @messages = Message.order(:created_at)
    @message = Message.new
  end

  def create
    @message = Message.new(message_params.merge(role: "user"))
    logger.info("Message created: #{@message.inspect}")

    if @message.save
      Message.create!(role: "assistant", content: generate_reply(@message.content))
      redirect_to root_path
    else
      @messages = Message.order(:created_at)
      render :index
    end
  end

  def clear
    Message.destroy_all
    redirect_to root_path
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end

  def generate_reply(input)
    cleaned_input = input.to_s.strip

    return "Bonjour ! Pose-moi une question et je t'aiderai avec plaisir." if cleaned_input.empty?

    "Tu as dit : \"#{cleaned_input}\". Je suis un chatbot Rails basique, mais on peut me connecter a une API IA ensuite."
  end
  
end
