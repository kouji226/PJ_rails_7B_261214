class CreateGoodsReceipts < ActiveRecord::Migration[6.1]
  def change
    create_table :goods_receipts do |t|
      t.references :item, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.integer :quantity
      t.date :received_on

      t.timestamps
    end
  end
end
