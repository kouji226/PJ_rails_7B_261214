# app/models/tech_keyword.rb
class TechKeyword < ApplicationRecord
  has_many :tech_trends, foreign_key: :keyword_id
  has_many :tech_articles, foreign_key: :keyword_id
end