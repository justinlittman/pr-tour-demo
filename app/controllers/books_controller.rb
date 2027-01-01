class BooksController < ApplicationController
  def index
    @books = Book.order(:title)
  end

  def show
    @book = Book.find(params[:id])
    @hold = @book.holds.pending.find_by(member: current_member)
  end
end
