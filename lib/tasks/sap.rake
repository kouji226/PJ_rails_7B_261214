namespace :sap do
  desc "Import SAP Excel/CSV files (development mode)"

  task import_all: :environment do
    puts "=== SAP IMPORT START ==="

    # ✅ Windowsデスクトップ（WSLから見たパス）
    base_path = "/mnt/c/Users/matumoto-1025/Desktop"

    Dir.glob("#{base_path}/*.csv").each do |file|

      # ✅ ファイル形式チェック
      if file.match(/\d{8}_inventory\.csv$/)
        puts "Inventory: #{file}"
        FetchInventorySnapshotJob.perform_later(file)

      elsif file.match(/\d{8}_issue\.csv$/)
        puts "Issue: #{file}"
        FetchTransactionsJob.perform_later(file, :issue)

      elsif file.match(/\d{8}_receipt\.csv$/)
        puts "Receipt: #{file}"
        FetchTransactionsJob.perform_later(file, :receipt)

      else
        next
      end
    end

    puts "=== SAP IMPORT END ==="
  end
end