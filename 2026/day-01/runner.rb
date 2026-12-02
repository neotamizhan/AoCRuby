def load(is_test = true)
  file_path = File.expand_path("../data#{is_test ? '-sample' : ''}.txt", __FILE__)

  File.readlines(file_path)
end

def process_part1(_input)
  lines = load(false)
  result = lines.map(&:to_i).tally.sort_by { |k, v| v }.reverse.to_a
  puts result[0..2].map { |k, v| k }.reduce(:*)
end

def process_part2(input)
  lines = load(false)
  result = lines.map(&:to_i).tally.sort_by { |k, v| v }.to_a
  puts result[0..2].map { |k, v| k }.reduce(:*)
end

def process
  input = load(false)
  process_part2(input)
end
