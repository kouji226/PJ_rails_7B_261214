class FifoCostCalculator
  def initialize(item_id, from, to)
    @item_id = item_id
    @from = from
    @to = to
  end

  def call
    labels = []
    costs = []

    layers = []

    snapshot = InventorySnapshot
                 .where(item_id: @item_id)
                 .order(:recorded_on)
                 .first

    return [[],[]] unless snapshot

    unit_price = Item.find(@item_id).unit_price

    layers << {
      qty: snapshot.quantity,
      price: unit_price
    }

    (@from..@to).each do |date|

      day_cost = 0

      GoodsReceipt
        .where(item_id: @item_id)
        .where(received_on: date)
        .each do |r|

        layers << {
          qty: r.quantity,
          price: r.unit_price
        }
      end

      StockOut
        .where(item_id: @item_id)
        .where(occurred_on: date)
        .each do |out|

        remaining = out.quantity

        while remaining > 0 && layers.any?

          layer = layers.first

          consume = [
            remaining,
            layer[:qty]
          ].min

          day_cost += consume * layer[:price]

          layer[:qty] -= consume
          remaining -= consume

          layers.shift if layer[:qty] == 0
        end
      end

      labels << date.strftime("%-m/%-d")
      costs << day_cost
    end

    [labels, costs]
  end
end