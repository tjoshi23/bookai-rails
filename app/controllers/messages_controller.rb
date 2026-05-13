class MessagesController < ApplicationController
  before_action :authenticate_user!

  def create
    @conversation = current_user.conversations.find(params[:conversation_id])
    @book = @conversation.book

    @conversation.messages.create!(role: 'user', content: params[:content])

    history = @conversation.messages.order(:created_at).last(10).map do |m|
      { role: m.role, content: m.content }
    end

    result = PythonAiService.query(
      question: params[:content],
      user_id: current_user.id,
      book_id: @book.id,
      history: history
    )

    @conversation.messages.create!(role: 'assistant', content: result['answer'])
    redirect_to book_conversation_path(@book, @conversation)
  end
end
