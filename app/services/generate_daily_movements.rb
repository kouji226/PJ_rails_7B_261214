# app\services\generate_daily_movements.rb

class GenerateDailyMovements
  def self.call(date)

    # ✅ 休日処理（完全版）
    if date.saturday? || date.sunday?
      puts "休日のため入出庫なし: #{date}"

      InventorySnapshot.where(recorded_on: date).delete_all

      prev_inventory = InventorySnapshot.where(recorded_on: date - 1)

      if prev_inventory.present?
        prev_inventory.each do |inv|
          InventorySnapshot.create!(
            item_id: inv.item_id,
            warehouse_id: inv.warehouse_id,
            recorded_on: date,
            quantity: inv.quantity,
            total_value: inv.quantity * (inv.item.unit_price || 0) # ✅ 重要
          )
        end

        puts "スナップショット引き継ぎ: #{date}"
      else
        puts "前日在庫なし: #{date}"
      end

      return
    end

    # ✅ 平日処理
    RandomMovementGenerator.generate_stock_outs(date)
    ReorderPointSimulator.call(date)
    InventoryUpdater.call(date)

    # warehouse = Warehouse.first
    # raise "Warehouseが無い" if warehouse.nil?

    stock_outs = StockOut.where(occurred_on: date)
    receipts   = GoodsReceipt.where(received_on: date)

    # puts "出庫件数: #{stock_outs.count}"
    # puts "入庫件数: #{receipts.count}"

    FileExporter.export_stock_outs(stock_outs, date)
    FileExporter.export_receipts(receipts, date)

  end

  class InventoryUpdater
    def self.call(date)
      prev_date = date - 1

      InventorySnapshot.where(recorded_on: date).delete_all

      prev_inventory = InventorySnapshot.where(recorded_on: prev_date)

      if prev_inventory.blank?
        puts "前日在庫がありません: #{prev_date}"
        return
      end

      stock_map   = StockOut.where(occurred_on: date).group(:item_id).sum(:quantity)
      receipt_map = GoodsReceipt.where(received_on: date).group(:item_id).sum(:quantity)

      prev_inventory.each do |inv|
        issued   = stock_map[inv.item_id] || 0
        received = receipt_map[inv.item_id] || 0

        new_qty = inv.quantity + received - issued

        InventorySnapshot.create!(
          item_id: inv.item_id,
          warehouse_id: inv.warehouse_id,
          recorded_on: date,
          quantity: new_qty,
          total_value: new_qty * (inv.item.unit_price || 0)   # ✅ これが本命
        )
      end
    end
  end
end
