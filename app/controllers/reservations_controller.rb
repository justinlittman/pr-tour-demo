class ReservationsController < ApplicationController
  before_action :set_book

  def create
    @book.reservations.create!(member: current_member)
    redirect_to @book, notice: t(".notice")
  end

  def destroy
    @book.reservations.find(params[:id]).destroy!
    redirect_to @book, notice: t(".notice")
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end
end
