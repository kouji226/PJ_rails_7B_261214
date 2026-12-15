class Admin::TechKeywordsController < ApplicationController
  def index
    @keywords = TechKeyword.includes(:tech_trends).all
    @candidates = TechCandidate.all
  end

end