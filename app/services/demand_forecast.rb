class DemandForecast
  def self.call(item_id, days = 5)
    stock_outs = StockOut
      .where(item_id: item_id)
      .order(:occurred_on)
      .last(days)

    return 0 if stock_outs.empty?

    stock_outs.sum(&:quantity) / stock_outs.size
  end
end