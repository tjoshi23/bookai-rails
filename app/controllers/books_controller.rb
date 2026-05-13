class BooksController < ApplicationController
  before_action :authenticate_user!

  def index
    @books = current_user.books.order(created_at: :desc)
  end

  def statuses
    statuses = current_user.books.pluck(:id, :status).to_h
    render json: statuses
  end

  def create
    @book = current_user.books.build(title: params[:book][:title], status: 'pending')
    @book.document.attach(params[:book][:document])
    if @book.save
      @book.update!(status: 'processing')
      BookIngestionJob.perform_later(@book.id)
      redirect_to books_path, notice: 'Book uploaded! Processing...'
    else
      @books = current_user.books.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @book = current_user.books.find(params[:id])
    PythonAiService.delete_book(user_id: current_user.id, book_id: @book.id)
    @book.destroy
    redirect_to books_path, notice: 'Book deleted.'
  end
end
