class CreateTechKeywords < ActiveRecord::Migration[6.1]
  def change
    create_table :tech_keywords do |t|
      t.string :name
      t.integer :category_id

      t.timestamps
    end
  end
end
