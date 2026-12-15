# lib\tasks\inventory.rake

namespace :inventory do
  desc "5/31 初期在庫投入"
  task import_inventory: :environment do
    require 'csv'

    path = "/mnt/c/users/matumoto-1025/Desktop/20260610_inventory.csv"
    target_date = Date.new(2026,5,31)

    raise "ファイルが無い" unless File.exist?(path)

    InventorySnapshot.where(recorded_on: target_date).delete_all

    CSV.foreach(path, headers: true) do |row|
      item = Item.find_by(code: row["品番"])
      next unless item

      InventorySnapshot.create!(
        item_id: item.id,
        warehouse_id: 5,
        recorded_on: target_date,
        quantity: row["数量"]
      )
    end

    puts "#{target_date} 在庫投入完了"
  end
  
  desc "日次在庫更新"
  task daily: :environment do
    date = ENV["DATE"] ? Date.parse(ENV["DATE"]) : Date.yesterday

    puts "処理開始: #{date}"

    prev = date - 1

    if InventorySnapshot.where(recorded_on: prev).blank?
      raise "前日在庫がありません: #{prev}"
    end

    GenerateDailyMovements.call(date)

    puts "完了: #{date}"
  end


end