require 'test_helper'

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "requires login" do
    get profiles_url
    assert_redirected_to new_user_session_url
  end

  test "should get index" do
    sign_in users(:one)
    get profiles_url
    assert_response :success
  end

  test "should get edit" do
    sign_in users(:one)
    get edit_profile_url(users(:one))
    assert_response :success
  end

  test "should get show" do
    sign_in users(:one)
    get profile_url(users(:one))
    assert_response :success
  end

  test "should get update" do
    sign_in users(:one)
    patch profile_url(users(:one))
    assert_response :success
  end
end
