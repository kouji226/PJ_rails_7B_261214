class StockOut < ApplicationRecord
  belongs_to :item
  belongs_to :warehouse
end
