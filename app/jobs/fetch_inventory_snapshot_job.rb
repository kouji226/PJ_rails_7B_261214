require 'csv'

class FetchInventorySnapshotJob < ApplicationJob
  queue_as :default

  def perform(file_path)
    rows = CSV.read(file_path, headers: true)
    warehouse = Warehouse.find(1) # ← 260612_追加
    snapshot_date = extract_date_from_filename(file_path)

    rows.each do |row|
      puts row.to_h   # ← 260612_追加
      InventorySnapshot.create!(
        recorded_on: snapshot_date,
        item_id: 1,
        warehouse: warehouse,   # ← 260612_追加
        quantity: row["数量"].to_s.gsub(",", "").to_f
      )
    end
  end

  private

  def extract_date_from_filename(file_path)
    # 例：20260610_inventory.csv
    file_path.match(/(\d{8})/)[1].to_date
  end
end