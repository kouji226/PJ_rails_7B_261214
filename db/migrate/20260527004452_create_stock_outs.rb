class CreateStockOuts < ActiveRecord::Migration[6.1]
  def change
    create_table :stock_outs do |t|
      t.references :item, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.integer :quantity
      t.date :occurred_on

      t.timestamps
    end
  end
end
