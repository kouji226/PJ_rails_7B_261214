class AddUniqueIndexToTechKeywords < ActiveRecord::Migration[6.1]
  def change
    add_index :tech_keywords, :name, unique: true
  end
end