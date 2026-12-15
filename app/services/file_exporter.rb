require 'csv'

class FileExporter
  def self.export_stock_outs(stock_outs, date)
    path = Rails.root.join("tmp", "#{date}_issue.csv")

    CSV.open(path, "w", write_headers: true, headers: ["品番", "数量", "日付", "品目","単価", "金額"]) do |csv|
      stock_outs.each do |s|
        csv << [s.item_id,
                s.quantity,
                s.occurred_on,
                s.item.name,
                s.unit_price,
                s.total_price
              ]
      end
    end

    puts "出庫CSV出力: #{path}"
  end

  def self.export_receipts(receipts, date)
    path = Rails.root.join("tmp", "#{date}_receipt.csv")

    CSV.open(path, "w", write_headers: true, headers: ["品番", "数量", "日付", "品目", "単価", "金額"]) do |csv|

      receipts.each do |r|
        csv << [
                r.item_id,
                r.quantity,
                r.received_on,
                r.item.name,
                r.unit_price,
                r.total_price
              ]
      end
    end

    puts "入庫CSV出力: #{path}"
  end
end
