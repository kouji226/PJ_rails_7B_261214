module Sap
  class InventorySnapshotFetcher
    def self.call(file_path)
      rows = CsvLoader.load(file_path)

      rows.each do |row|
        InventorySnapshot.create!(
          snapshot_date: row["date"],
          material_code: row["material"],
          qty_total: row["qty"],
          plant_code: row["plant"]
        )
      end
    end
  end
end