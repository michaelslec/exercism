=begin
Write your code for the 'Rna Transcription' exercise in this file. Make the tests in
`rna_transcription_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/rna-transcription` directory.
=end


module Complement
  extend self

  COMPLEMENTS = { "A" => "U", "T" => "A", "C" => "G", "G" => "C", "" => ""}.freeze

  def of_dna(dna_string)
    result = "0" * dna_string.length

    dna_string.each_char.with_index do |char, index|
      result[index] = COMPLEMENTS[char]
    end

    return result
  end

end