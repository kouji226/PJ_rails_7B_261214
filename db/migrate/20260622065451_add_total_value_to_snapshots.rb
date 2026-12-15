class AddTotalValueToSnapshots < ActiveRecord::Migration[6.1]
  def change
    add_column :inventory_snapshots, :total_value, :integer
  end
end