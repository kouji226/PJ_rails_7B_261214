# app/services/recalculate_stock.rb

class RecalculateStock
  def call
    warehouse = Warehouse.first

    puts "=== 在庫再計算開始 ==="

    Item.find_each do |item|
      total_in = GoodsReceipt.where(item: item).sum(:quantity)
      total_out = StockOut.where(item: item).sum(:quantity)

      stock = total_in - total_out

      if stock < 0
        puts "⚠️ item_id=#{item.id} 在庫がマイナス: #{stock}"

        correction = stock.abs

        GoodsReceipt.create!(
          item: item,
          warehouse: warehouse,
          quantity: correction,
          received_on: Date.today,
          unit_price: item.unit_price
        )

        puts "✅ 補正: +#{correction}"
      else
        puts "OK item_id=#{item.id} 在庫=#{stock}"
      end
    end

    puts "=== 在庫再計算終了 ==="
  end
end