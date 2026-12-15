require "test_helper"

class TechKeywordsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get tech_keywords_index_url
    assert_response :success
  end
end
