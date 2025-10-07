require "test_helper"

class MarkerProgressesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get marker_progresses_index_url
    assert_response :success
  end

  test "should get toggle" do
    get marker_progresses_toggle_url
    assert_response :success
  end

  test "should get bulk" do
    get marker_progresses_bulk_url
    assert_response :success
  end
end
