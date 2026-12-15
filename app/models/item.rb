# app\models\item.rb

class Item < ApplicationRecord
  has_many :goods_receipts
  has_many :stock_outs
  has_many :inventory_snapshots
  has_many :material_issues
  has_many :purchase_orders

  # 在庫計算（入庫 - 出庫）
  def stock_quantity
    goods_receipts.sum(:quantity) - stock_outs.sum(:quantity)
  end
end

