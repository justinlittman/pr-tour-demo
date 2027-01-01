require "test_helper"

class AvailabilityComponentTest < ViewComponent::TestCase
  test "a book on loan shows its due date" do
    render_inline AvailabilityComponent.new(book: books(:kindred), member: members(:ada))
    assert_text "On loan until"
  end

  test "a book with no loan or queue is available" do
    render_inline AvailabilityComponent.new(book: books(:middlemarch), member: members(:ada))
    assert_text "Available"
  end
end
