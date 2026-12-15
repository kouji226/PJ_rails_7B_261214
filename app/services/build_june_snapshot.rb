class BuildJuneSnapshot
  def call
    warehouse = Warehouse.first || Warehouse.create!(name: "Default")
    Item.find_each do |item|

      # ✅ 5月の初期在庫
      base = InventorySnapshot
               .where(item: item)
               .order(:recorded_on)
               .first

      next unless base

      stock = base.quantity

      receipts = GoodsReceipt.where(item: item)
      issues   = StockOut.where(item: item)

      # ✅ 5月の累積計算
      issues_by_date = issues.group("DATE(occurred_on)").sum(:quantity)
      receipts_by_date = receipts.group("DATE(received_on)").sum(:quantity)

      (Date.new(2026,5,1)..Date.new(2026,5,31)).each do |date|
        issued = issues_by_date[date] || 0
        received = receipts_by_date[date] || 0

        stock = stock - issued + received
      end

      # ✅ 6月1日の在庫を保存
      InventorySnapshot.create!(
        item: item,
        warehouse: warehouse,
        recorded_on: Date.new(2026,6,1),
        quantity: stock,
        total_value: stock * (item.unit_price || 0)
      )

    end
  end
end