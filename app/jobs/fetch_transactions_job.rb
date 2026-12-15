require 'csv'

class FetchTransactionsJob < ApplicationJob
  queue_as :default

  def perform(file_path, type)
    rows = CSV.read(file_path, headers: true)
    warehouse = Warehouse.find(1) # ← 260612_追加
    rows.each do |row|
      puts row.inspect

      date = row["出庫日"] || row["入庫日"]
      material_code = row["品番"]
      qty  = row["数量"]

      # ✅ ここ強化
      next if date.nil? || qty.nil? || material_code.nil?

      if type == :issue

        StockOut.create!(
          occurred_on: Date.parse(date),
          item_id: 1,
          warehouse: warehouse,   # ← 260612_追加
          quantity: qty.to_s.gsub(",", "").to_f
        )

      elsif type == :receipt

        GoodsReceipt.create!(
          received_on: Date.parse(date),
          item_id: 1,
          warehouse: warehouse,   # ← 260612_追加
          quantity: qty.to_s.gsub(",", "").to_f
        )

      end
    end
  end
end