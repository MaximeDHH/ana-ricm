require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get accueil" do
    get pages_accueil_url
    assert_response :success
  end

  test "should get organisation" do
    get pages_organisation_url
    assert_response :success
  end

  test "should get histoire" do
    get pages_histoire_url
    assert_response :success
  end

  test "should get adhesion" do
    get pages_adhesion_url
    assert_response :success
  end

  test "should get contact" do
    get pages_contact_url
    assert_response :success
  end
end
