require 'csv'

module Sap
  class CsvLoader
    def self.load(file_path)
      CSV.read(file_path, headers: true)
    end
  end
end