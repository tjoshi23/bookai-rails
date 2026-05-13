class ConversationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book

  def new
    @conversation = @book.conversations.build
  end

  def show
    @conversation = @book.conversations.find(params[:id])
    @messages = @conversation.messages.order(:created_at)
  end

  def create
    @conversation = @book.conversations.create!(user: current_user)
    redirect_to book_conversation_path(@book, @conversation)
  end

  private

  def set_book
    @book = current_user.books.find(params[:book_id])
  end
end
