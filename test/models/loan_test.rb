require "test_helper"

class LoanTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper

  test "a new loan is due after the loan period" do
    loan = books(:middlemarch).loans.create!(member: members(:ada))
    assert_equal 21.days.from_now.to_date, loan.due_on
  end

  test "returning a book notifies the next member in line" do
    assert_enqueued_with(job: ReservationReadyJob, args: [ reservations(:kindred_for_cleo).id ]) do
      loans(:kindred_to_ben).return!
    end
    assert reservations(:kindred_for_cleo).reload.ready?
    assert_not reservations(:kindred_for_ada).reload.ready?
  end

  test "a loan past its due date is overdue" do
    loan = loans(:kindred_to_ben)
    loan.update!(due_on: 1.day.ago.to_date)
    assert loan.overdue?
    assert_includes Loan.overdue, loan
  end
end
