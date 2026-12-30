require 'test_helper'

class SeatsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "books every seat selected on the page" do
    sign_in users(:one)
    # Same format as the booking form in books/show.html.erb
    assert_difference('Seat.count', 2) do
      post seats_url, params: { book_id: books(:one).id, seat: 'null,2_1,2_2' }
    end
    assert_redirected_to book_url(books(:one))
    assert_equal %w(2_1 2_2), Seat.where(user_id: users(:one).id, book: books(:one)).where.not(row_col: '1_3').order(:row_col).pluck(:row_col)
  end

  test "books nothing when no seat is selected" do
    sign_in users(:one)
    assert_no_difference('Seat.count') do
      post seats_url, params: { book_id: books(:one).id, seat: '' }
    end
    assert_redirected_to book_url(books(:one))
  end

  test "refuses the whole booking when one seat is already taken" do
    sign_in users(:one)
    assert_no_difference('Seat.count') do
      post seats_url, params: { book_id: books(:one).id, seat: 'null,2_1,1_4' }
    end
    follow_redirect!
    assert_select '.alert-danger', /just been booked/
  end

  test "allows the same seat for a different movie" do
    sign_in users(:one)
    assert_difference('Seat.count', 1) do
      post seats_url, params: { book_id: books(:two).id, seat: 'null,1_4' }
    end
  end

  test "should get new" do
    get seats_new_url
    assert_response :success
  end
end
