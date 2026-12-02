def load(is_test = true)
  file_path = File.expand_path("../data#{is_test ? '-sample' : ''}.txt", __FILE__)

  File.readlines(file_path)
end

#
def get_neighbors(x,y, arr)
  [[x-1,y-1],[x-1,y],[x-1,y+1],[x,y-1], [x,y+1],[x+1,y-1],[x+1,y],[x+1,y+1]].map { |x,y| arr[x][y] if x >= 0 && y >= 0 && x < arr.length && y < arr[0].length}.compact
end

def process_part1(_input)
  arr = _input.map { |x| x.chomp.split('') }
  count = 0
  arr.each_with_index do |row, i|
    row.each_with_index do |col, j|
      if col == '@'
        neighbors = get_neighbors(i,j, arr).select { |x| x == '@' }.length
        count += 1 if neighbors < 4
      end
    end
  end
  puts count
end

def process_part2(_input)
  arr = _input.map { |x| x.chomp.split('') }
  total_removed = 0
  
  loop do
    to_remove = []
    arr.each_with_index do |row, i|
      row.each_with_index do |col, j|
        if col == '@'
          neighbors = get_neighbors(i, j, arr).select { |x| x == '@' }.length
          if neighbors < 4
            to_remove << [i, j]
          end
        end
      end
    end
    
    break if to_remove.empty?
    
    total_removed += to_remove.length
    to_remove.each do |r, c|
      arr[r][c] = '.' # Remove the roll
    end
  end
  
  puts total_removed
end

def process
  input = load(false)
  # process_part1(input)
  process_part2(input)
end
