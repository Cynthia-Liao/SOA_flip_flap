# frozen_string_literal: true

# Module that can be included (mixin) to take and output TSV data
module TsvBuddy
  # Converts a String with TSV data into internal data structure @data
  # arguments: tsv - a String in TSV format
  # returns: nothing
  def take_tsv(tsv)
    lines = tsv.split("\n")
    headers = lines[0].split("\t")
    values = lines[1..].map { |line| line.split("\t") }
    records = []
    values.each do |value|
      record = {}
      headers.each_with_index { |header, h_index| record[header] = value[h_index] }
      records.push(record)
    end
    @data = records
  end

  # Converts @data into tsv string
  # arguments: none
  # returns: String in TSV format
  def to_tsv
    headers = @data[0].keys
    lines = []
    lines.push(headers.join("\t"))
    @data.each do |record|
      line = headers.map { |header| record[header] }
      lines.push(line.join("\t"))
    end
    "#{lines.join("\n")}\n"
  end
end
