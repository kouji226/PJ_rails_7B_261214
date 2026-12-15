class CreateTechTrends < ActiveRecord::Migration[6.1]
  def change
    create_table :tech_trends do |t|
      t.integer :keyword_id
      t.date :date
      t.integer :score

      t.timestamps
    end
  end
end
