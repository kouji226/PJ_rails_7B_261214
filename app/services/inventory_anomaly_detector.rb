class InventoryAnomalyDetector
  def self.call(date)
    alerts = []

    today = InventorySnapshot.where(recorded_on: date)
    yesterday = InventorySnapshot.where(recorded_on: date - 1)

    today.each do |t|
      y = yesterday.find { |y| y.item_id == t.item_id }
      next if y.nil?

      # ✅ 異常条件
      if t.quantity > y.quantity * 1.5
        alerts << "在庫急増: #{t.item.name}"
      end

      # ✅ 追加（おすすめ）
      if t.quantity < y.quantity * 0.5
        alerts << "在庫急減: #{t.item.name}"
      end
    end

    alerts
  end
end