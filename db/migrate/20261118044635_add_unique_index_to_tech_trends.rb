class AddUniqueIndexToTechTrends < ActiveRecord::Migration[6.1]
  def change
    add_index :tech_trends,
              [:keyword_id, :date],
              unique: true,
              name: "idx_trends_keyword_date"
  end
end
