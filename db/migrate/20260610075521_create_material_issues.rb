class CreateMaterialIssues < ActiveRecord::Migration[6.1]
  def change
    create_table :material_issues do |t|
      t.date :issue_date
      t.string :material_code
      t.float :quantity

      t.timestamps
    end
  end
end
