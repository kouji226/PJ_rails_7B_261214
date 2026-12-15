class ProfitCalculator
  def self.call(date)
    sales = StockOut.where(occurred_on: date).sum(:total_price)
    purchase = GoodsReceipt.where(received_on: date).sum(:total_price)

    sales - purchase
  end
end