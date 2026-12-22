require "./src/vristom.cr"

phonemes = ARGV[0].split(" ")

size_limit = phonemes.size
index      = 0

size_limit.times do
  VristomDSL.chunk_vristom(phonemes[index])

  index = index + 1
end

puts " "
