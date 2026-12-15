class TechKeywordRelation < ApplicationRecord
  belongs_to :parent_keyword
  belongs_to :child_keyword
end
