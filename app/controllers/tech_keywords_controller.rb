# app/controllers/tech_keywords_controller.rb
class TechKeywordsController < ApplicationController
  def index
    @keywords = TechKeyword.includes(:tech_trends).all
  end
end