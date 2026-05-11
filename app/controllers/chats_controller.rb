class ChatsController < ApplicationController
  def index
    @messages = Message.order(:created_at)
    @message = Message.new
    @debug_message = "Bonjour depuis le controller"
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

  def generate_reply(_input)
    conversation = Message.order(:created_at).last(20).map do |m|
      { "role" => m.role, "content" => m.content.to_s.strip }
    end

    return "Bonjour ! Pose-moi une question et je t'aiderai avec plaisir." if conversation.empty?

    OpenaiChatService.reply(conversation)
  end
  
end
