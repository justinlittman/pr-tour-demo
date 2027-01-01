# Runs hourly (config/recurring.yml): holds nobody collected within the pickup window pass to the next member.
class ExpireHoldsJob < ApplicationJob
  queue_as :default

  def perform
    Hold.lapsed.find_each(&:expire!)
  end
end
