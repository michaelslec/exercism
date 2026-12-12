=begin
Write your code for the 'Diamond' exercise in this file. Make the tests in
`diamond_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/diamond` directory.
=end

# Generates letter diamonds.
module Diamond
  extend self

  def make_diamond(target_letter)
    center = target_letter.ord - "A".ord
    blank = " " * (2 * center + 1) + "\n"

    top = Array.new(center + 1) do |distance|
      row = blank.dup
      letter = "A".ord + distance
  
      row.setbyte(center - distance, letter)
      row.setbyte(center + distance, letter)
  
      row
    end
    
    (top + top.reverse.drop(1)).join
  end
end