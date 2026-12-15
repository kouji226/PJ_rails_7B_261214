require "test_helper"

class Admin::TechKeywordsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_tech_keywords_index_url
    assert_response :success
  end
end
