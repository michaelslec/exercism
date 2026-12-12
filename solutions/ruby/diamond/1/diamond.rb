=begin
Write your code for the 'Diamond' exercise in this file. Make the tests in
`diamond_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/diamond` directory.
=end

# Generates letter diamonds.
module Diamond
  extend self

  # A Letter is a String consisting of exactly one
  # uppercase English letter, "A" through "Z".
  
  # A Row is a String containing letters and spaces.
  # Interpretation: one horizontal line without a newline.
  
  # Rows is an Array of Row values.
  # Interpretation: horizontal lines ordered from top to bottom.
  
  # A Diamond is a String consisting of newline-terminated
  # rows arranged in a symmetric letter diamond.
  
  # Letter -> Diamond
  # Produces a diamond with letter at its widest point.
  # Examples
  # "A" -> "A\n"
  # "B" -> " A \nB B\n A \n" 
  def make_diamond(letter)
    top = upper_rows(letter)
    bottom = top.reverse.drop(1)

    (top + bottom).join("\n") + "\n"
  end

  # Letter -> Rows
  # Produces upper rows, including widest row
  # Examples
  # "A" -> ["A"]
  # "B" -> [" A ", "B B"]
  # "C" -> ["  A  ", " B B ", "C   C"]
  def upper_rows(target_letter)
    bodies = ("A"..target_letter).map {|letter| row_body(letter)}
    width = bodies.last.size

    bodies.map {|body| body.center(width)}
  end

  # Letter -> String
  # Produces a row without outer padding
  # Examples
  # "A" -> "A"
  # "B" -> "B B"
  # "C" -> "C   C"
  def row_body(letter)
    return "A" if letter == "A"

    distance = letter.ord - "A".ord
    gap = " " * (2 * distance - 1)
    
    letter + gap + letter
  end
end