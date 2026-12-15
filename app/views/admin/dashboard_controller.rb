# app\views\admin\dashboard_controller.rb

class Admin::DashboardController < ApplicationController

  def inventory_value
    from = Date.today - 30
    to   = Date.today

    @labels = []
    @value_data = []

    (from..to).each do |date|
      total = InventorySnapshot
                .where(recorded_on: date)
                .joins(:item)
                .sum("quantity * items.unit_price")

      @labels << date
      @value_data << total
    end
  end

end