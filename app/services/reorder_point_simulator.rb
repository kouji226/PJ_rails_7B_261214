# app\services\reorder_point_simulator.rb

class ReorderPointSimulator

  LEAD_TIME = 3

  def self.call(date)
    warehouse = Warehouse.first
    Item.find_each do |item|

      max_snapshot = InventorySnapshot.find_by(
        item: item,
        recorded_on: Date.new(2026, 6, 1)
      )

      next unless max_snapshot

      max_stock = max_snapshot.quantity
      
      target_stock = max_stock
      reorder_point = (target_stock * 0.5).to_i

      current_snapshot = InventorySnapshot.find_by(
        item: item,
        recorded_on: date - 1
      )

      next unless current_snapshot

      current_stock = current_snapshot.quantity

      if current_stock <= reorder_point

        puts "REORDER #{item.id}"

        open_receipt =
          GoodsReceipt
            .where(item: item)
            .where(received_on: date..(date + LEAD_TIME))
            .sum(:quantity)

        projected_stock =
          current_stock + open_receipt

        next if projected_stock > reorder_point

        receipt_qty =
          max_stock - projected_stock

        next if receipt_qty <= 0

        puts "CREATE RECEIPT #{item.id}"

        GoodsReceipt.create!(
          item: item,
          warehouse: warehouse,
          quantity: receipt_qty,
          received_on: date + LEAD_TIME,
          unit_price: item.unit_price || 10
        )

        puts [
          item.id,
          max_stock,
          reorder_point,
          current_stock
        ].join(" | ")

        # puts "item=#{item.id}"
        # puts "max_snapshot=#{max_snapshot.present?}"
        # puts "current_snapshot=#{current_snapshot.present?}"

        # unless current_snapshot
        #   puts "snapshot missing #{item.id} #{date - 1}"
        #   next
        # end

      end

    end
  end
end