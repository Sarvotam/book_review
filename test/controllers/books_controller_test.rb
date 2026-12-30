require 'test_helper'

class BooksControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup { sign_in users(:admin) }

  test "creates a movie with a category" do
    assert_difference('Book.count', 1) do
      post books_url, params: { category_id: categories(:one).id, book: { title: 'New' } }
    end
    assert_redirected_to root_url
  end

  test "shows the form again when the category is missing" do
    assert_no_difference('Book.count') do
      post books_url, params: { category_id: '', book: { title: 'Kept title' } }
    end
    assert_response :success
    assert_select '.alert-danger', /Category must exist/
    assert_select 'input[value="Kept title"]'
  end

  test "shows the edit form again when the category is invalid" do
    patch book_url(books(:one)), params: { book: { category_id: '' } }
    assert_response :success
    assert_select '.edit-book-form'
    assert_equal categories(:one), books(:one).reload.category
  end
end
