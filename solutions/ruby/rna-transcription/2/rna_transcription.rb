=begin
Write your code for the 'Rna Transcription' exercise in this file. Make the tests in
`rna_transcription_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/rna-transcription` directory.
=end


module Complement
  extend self

  def of_dna(dna)
    validate!(dna)
    dna.tr("ACGT", "UGCA")
  end

  private

  def validate!(dna)
    raise(ArgumentError, "invalid nucleotide") if dna.match?(/[^ACGT]/)
  end
end
