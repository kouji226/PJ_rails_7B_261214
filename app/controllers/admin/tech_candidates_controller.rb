class Admin::TechCandidatesController < ApplicationController

  def index
    @candidates = TechCandidate.all
  end

  def update
    c = TechCandidate.find(params[:id])
    c.update(selected: !c.selected)
    redirect_to admin_tech_keywords_path
  end

end
