class CreateInventorySnapshots < ActiveRecord::Migration[6.1]
  def change
    create_table :inventory_snapshots do |t|
      t.references :item, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.integer :quantity
      t.date :recorded_on

      t.timestamps
    end
  end
end
