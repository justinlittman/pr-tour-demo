class HoldsController < ApplicationController
  before_action :set_book

  def create
    @book.holds.create!(member: current_member)
    redirect_to @book, notice: t(".notice")
  end

  def destroy
    @book.holds.find(params[:id]).destroy!
    redirect_to @book, notice: t(".notice")
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end
end
