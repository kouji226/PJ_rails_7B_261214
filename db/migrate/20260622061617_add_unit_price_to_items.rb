class AddUnitPriceToItems < ActiveRecord::Migration[6.1]
  def change
    add_column :items, :unit_price, :integer
  end
end
