module Sap
  class IssueFetcher
    def self.call(file_path)
      rows = CsvLoader.load(file_path)

      rows.each do |row|
        MaterialIssue.create!(
          issue_date: row["date"],
          material_code: row["material"],
          quantity: row["qty"]
        )
      end
    end
  end
end