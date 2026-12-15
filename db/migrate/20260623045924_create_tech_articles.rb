class CreateTechArticles < ActiveRecord::Migration[6.1]
  def change
    create_table :tech_articles do |t|
      t.integer :keyword_id
      t.string :title
      t.string :url
      t.text :content

      t.timestamps
    end
  end
end
