class ChangePriceColumnsToBigint < ActiveRecord::Migration[6.1]
  def change
    change_column :stock_outs, :total_price, :bigint
    change_column :goods_receipts, :total_price, :bigint
    change_column :inventory_snapshots, :total_value, :bigint
  end
end