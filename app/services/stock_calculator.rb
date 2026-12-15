class StockCalculator
  def initialize(item_id, from = nil, to = nil)
    @item_id = item_id
    @from = from.present? ? Date.parse(from) : nil
    @to = to.present? ? Date.parse(to) : Date.today
  end

  def call
    labels = []
    stocks = []
    values = []

    from = @from || Date.new(2026,6,1)
    to   = @to   || Date.new(2026,6,30)

    snapshot = InventorySnapshot.where(item_id: @item_id).order(:recorded_on).first
    return [[], [], []] unless snapshot

    # ✅ FIFO在庫レイヤー
    layers = []

    unit_price = Item.find(@item_id).unit_price || 10
    layers << { qty: snapshot.quantity, price: unit_price || 10 }

    (from..to).each do |date|

      # ✅ 入庫
      receipts = GoodsReceipt.where(item_id: @item_id)
                             .where("DATE(received_on) = ?", date)

      receipts.each do |r|
        price = r.unit_price || unit_price
        layers << { qty: r.quantity, price: price }
      end

      # ✅ 出庫
      issued = StockOut.where(item_id: @item_id)
                        .where("DATE(occurred_on) = ?", date)
                        .sum(:quantity)

      remaining = issued

      while remaining > 0 && layers.any?
        layer = layers.first

        if layer[:qty] <= remaining
          remaining -= layer[:qty]
          layers.shift
        else
          layer[:qty] -= remaining
          remaining = 0
        end
      end

      # ✅ 集計
      total_quantity = layers.sum { |l| l[:qty] }
      total_cost     = layers.sum { |l| l[:qty] * (l[:price] || 10) }

      labels << date.strftime("%-m/%-d")
      stocks << total_quantity
      values << total_cost
    end

    [labels, stocks, values]
  end
end