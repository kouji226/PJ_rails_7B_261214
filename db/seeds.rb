# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

puts "==== START SEED ===="

require "csv"

warehouse = Warehouse.first || Warehouse.create!(
  name: "デフォルト倉庫",
  code: "WH01"
)

def extract_value(row, keyword)
  key = row.headers.find { |h| h.to_s.include?(keyword) }
  row[key]&.strip
end

# ✅ 在庫（基準日）
puts "inventory start"
base_date = Date.new(2026, 5, 1)

CSV.foreach("/mnt/c/users/matumoto-1025/Desktop/20260610_inventory.csv", headers: true) do |row|
  code = extract_value(row, "品番")
  name = extract_value(row, "品名")

  next if code.blank?

  item = Item.find_or_create_by(code: code) do |i|
    i.name = name
  end

  InventorySnapshot.create!(
    item_id: item.id,
    warehouse_id: warehouse.id,
    quantity: extract_value(row, "数量").to_i,
    recorded_on: base_date
  )
end

# ✅ 入庫
puts "receipt start"
CSV.foreach("/mnt/c/users/matumoto-1025/Desktop/20260610_receipt.csv", headers: true) do |row|
  code = extract_value(row, "品番")
  name = extract_value(row, "品名")
  date = Date.parse(extract_value(row, "入庫日")) rescue nil

  next if code.blank? || date.nil?

  item = Item.find_or_create_by(code: code) do |i|
    i.name = name
  end

  GoodsReceipt.create!(
    item_id: item.id,
    warehouse_id: warehouse.id,
    quantity: extract_value(row, "数量").to_i,
    received_on: date
  )
end

# ✅ 出庫
puts "issue start"
CSV.foreach("/mnt/c/users/matumoto-1025/Desktop/20260610_issue.csv", headers: true) do |row|
  code = extract_value(row, "品番")
  name = extract_value(row, "品名")
  date = Date.parse(extract_value(row, "出庫日")) rescue nil

  next if code.blank? || date.nil?

  item = Item.find_or_create_by(code: code) do |i|
    i.name = name
  end

  StockOut.create!(
    item_id: item.id,
    warehouse_id: warehouse.id,
    quantity: extract_value(row, "数量").to_i,
    occurred_on: date
  )
end

puts "==== SEED FINISHED ===="