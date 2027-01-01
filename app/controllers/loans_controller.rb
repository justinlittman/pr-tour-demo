class LoansController < ApplicationController
  def create
    book = Book.find(params[:book_id])
    book.loans.create!(member: current_member)
    book.reservations.pending.find_by(member: current_member)&.fulfill!
    redirect_to book, notice: t(".notice", title: book.title)
  end

  def return
    loan = Loan.find(params[:id])
    loan.return!
    redirect_to loan.book, notice: t(".notice", title: loan.book.title)
  end
end
