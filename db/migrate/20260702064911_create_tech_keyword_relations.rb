class CreateTechKeywordRelations < ActiveRecord::Migration[6.1]
  def change
    create_table :tech_keyword_relations do |t|

      t.bigint :parent_keyword_id
      t.bigint :child_keyword_id

      t.integer :rank

      t.datetime :discovered_at

      t.timestamps
    end

    add_foreign_key(
      :tech_keyword_relations,
      :tech_keywords,
      column: :parent_keyword_id
    )

    add_foreign_key(
      :tech_keyword_relations,
      :tech_keywords,
      column: :child_keyword_id
    )
  end
end