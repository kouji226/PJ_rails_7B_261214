class Admin::DashboardController < ApplicationController

  def profit
    data = InventorySnapshot.order(:recorded_on)

    @labels = data.pluck(:recorded_on)

    values = data.pluck(:total_value).map { |v| v || 0 }

    # 仮：差分を利益にする
    @values = values.each_cons(2).map { |a, b| b - a }
  end

  def inventory_value
    start_date = Date.new(2026, 6, 1)
    end_date   = Date.new(2026, 6, 30)

    @labels = []
    @values = []
    @value_data = []

    stock = 100      # 初期在庫量（仮）
    unit_price = 10  # 単価（仮）

    (start_date..end_date).each do |date|
      # ダミー：日々の変動
      stock += rand(-5..10)

      value = stock * unit_price

      @labels << date.strftime("%-m/%-d")
      @values << stock
      @value_data << value
    end
  end

end