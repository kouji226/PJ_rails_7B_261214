# app/services/recalculate_stock.rb

class RecalculateStock
  def call
    warehouse = Warehouse.first

    raise "Warehouseが存在しません" unless warehouse

    Item.find_each do |item|
      total_in  = GoodsReceipt.where(item: item).sum(:quantity)
      total_out = StockOut.where(item: item).sum(:quantity)

      stock = total_in - total_out

      next unless stock < 0

      correction = stock.abs

      GoodsReceipt.create!(
        item: item,
        warehouse: warehouse,
        quantity: correction,
        received_on: Date.today
      )

      puts "✅ item_id=#{item.id} 補正 #{correction}"
    end
  end
end
