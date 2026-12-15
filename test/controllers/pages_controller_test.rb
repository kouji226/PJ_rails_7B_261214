require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get specification" do
    get pages_specification_url
    assert_response :success
  end
end
