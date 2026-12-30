require 'test_helper'

class ReviewsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @book = books(:one)
    @review = Review.create!(book: @book, user: users(:one), rating: 3, comment: 'Original')
  end

  test "guest cannot create a review" do
    assert_no_difference('Review.count') do
      post book_reviews_url(@book), params: { review: { rating: 5, comment: 'x' } }, xhr: true
    end
    assert_response :unauthorized
  end

  test "guest cannot update a review" do
    patch book_review_url(@book, @review), params: { review: { comment: 'Changed' } }
    assert_redirected_to new_user_session_url
    assert_equal 'Original', @review.reload.comment
  end

  test "guest cannot delete a review" do
    assert_no_difference('Review.count') do
      delete book_review_url(@book, @review), xhr: true
    end
    assert_response :unauthorized
  end

  test "another user cannot edit, update or delete a review" do
    sign_in users(:two)

    get edit_book_review_url(@book, @review)
    assert_redirected_to root_url

    patch book_review_url(@book, @review), params: { review: { comment: 'Changed' } }
    assert_redirected_to root_url
    assert_equal 'Original', @review.reload.comment

    assert_no_difference('Review.count') do
      delete book_review_url(@book, @review), xhr: true
    end
    assert_response :forbidden
  end

  test "author can create, edit, update and delete a review" do
    sign_in users(:one)

    assert_difference('Review.count', 1) do
      post book_reviews_url(@book), params: { review: { rating: 5, comment: 'New' } }, xhr: true
    end
    assert_response :success
    assert_equal users(:one), Review.last.user

    get edit_book_review_url(@book, @review)
    assert_response :success

    patch book_review_url(@book, @review), params: { review: { comment: 'Changed' } }
    assert_redirected_to book_url(@book)
    assert_equal 'Changed', @review.reload.comment

    assert_difference('Review.count', -1) do
      delete book_review_url(@book, @review), xhr: true
    end
    assert_response :success
  end
end
