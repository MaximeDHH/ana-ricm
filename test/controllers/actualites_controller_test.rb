require "test_helper"

class ActualitesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get actualites_index_url
    assert_response :success
  end

  test "should get show" do
    get actualites_show_url
    assert_response :success
  end
end
