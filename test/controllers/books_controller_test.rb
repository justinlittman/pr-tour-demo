require "test_helper"

class BooksControllerTest < ActionDispatch::IntegrationTest
  test "the catalogue lists every book" do
    get root_path
    assert_response :success
    assert_select ".book", 2
  end

  test "a book page shows its availability" do
    get book_path(books(:kindred))
    assert_response :success
    assert_select ".availability"
  end
end
