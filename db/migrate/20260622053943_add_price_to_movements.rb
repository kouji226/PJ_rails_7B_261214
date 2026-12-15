class AddPriceToMovements < ActiveRecord::Migration[6.1]
  def change
    add_column :stock_outs, :unit_price, :integer
    add_column :stock_outs, :total_price, :integer

    add_column :goods_receipts, :unit_price, :integer
    add_column :goods_receipts, :total_price, :integer
  end
end
