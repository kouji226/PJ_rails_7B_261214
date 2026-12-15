# app/services/random_movement_generator.rb

class RandomMovementGenerator
  def self.generate_stock_outs(date)
    warehouse = Warehouse.first
    raise "Warehouseが無い" if warehouse.nil?

    # 当日の出庫を作り直し
    StockOut.where(occurred_on: date).delete_all

    # 対象品目
    target_items = Item.order("RANDOM()").limit(rand(5..50))

    target_items.each do |item|

      current_stock = InventorySnapshot
                        .where(item_id: item.id)
                        .order(recorded_on: :desc)
                        .first
                        &.quantity.to_i

      next if current_stock <= 0

      max_stock = InventorySnapshot
                    .where(item_id: item.id)
                    .where("recorded_on >= ?", date - 60)
                    .maximum(:quantity) || current_stock

      base_qty = [(max_stock * 0.1).to_i, 1].max

      quantity_out = rand(1..base_qty)

      quantity_out = [
        quantity_out,
        current_stock
      ].min

      price = item.unit_price || rand(100..500)

      StockOut.create!(
        item_id: item.id,
        warehouse_id: warehouse.id,
        quantity: quantity_out,
        unit_price: price,
        total_price: quantity_out * price,
        occurred_on: date
      )
    end
  end
end