require 'csv'

class ExportJuneCsv
  def call
    export_inventory
    export_receipts
    export_stock_outs
    puts "✅ CSV出力完了"
  end

  private

  # ① 6月初日の在庫
  def export_inventory
    date = Date.new(2026, 6, 1)

    CSV.open("june_inventory.csv", "w") do |csv|
      csv << ["item_id", "stock"]

      Item.find_each do |item|
        total_in = GoodsReceipt.where(item: item).where("received_on < ?", date).sum(:quantity)
        total_out = StockOut.where(item: item).where("occurred_on < ?", date).sum(:quantity)

        stock = total_in - total_out

        csv << [item.id, stock]
      end
    end
  end

  # ② 6月入庫
  def export_receipts
    from = Date.new(2026, 6, 1)
    to   = Date.new(2026, 6, 30)

    receipts = GoodsReceipt.where(received_on: from..to)

    CSV.open("june_receipts.csv", "w") do |csv|
      csv << ["item_id", "quantity", "received_on"]

      receipts.find_each do |r|
        csv << [r.item_id, r.quantity, r.received_on]
      end
    end
  end

  # ③ 6月出庫
  def export_stock_outs
    from = Date.new(2026, 6, 1)
    to   = Date.new(2026, 6, 30)

    stock_outs = StockOut.where(occurred_on: from..to)

    CSV.open("june_stock_outs.csv", "w") do |csv|
      csv << ["item_id", "quantity", "occurred_on"]

      stock_outs.find_each do |s|
        csv << [s.item_id, s.quantity, s.occurred_on]
      end
    end
  end
end