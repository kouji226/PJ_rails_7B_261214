class CreateTechCandidates < ActiveRecord::Migration[6.1]
  def change
    create_table :tech_candidates do |t|
      t.string :name
      t.boolean :selected

      t.timestamps
    end
  end
end
