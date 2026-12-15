class RunInventorySimulation
  def self.call(start_date, end_date)

    InventorySnapshot.delete_all
    GoodsReceipt.delete_all
    StockOut.delete_all

    SeedOpeningInventory.call(start_date)

    ((start_date + 1)..end_date).each do |date|
      GenerateDailyMovements.call(date)
      ReorderPointSimulator.call(date)
    end

  end
end