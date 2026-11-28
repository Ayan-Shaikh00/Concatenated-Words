
def find_all_concatenated_words_in_a_dict(words)
  words.sort_by!(&:length)

  word_set = {}
  result = []

  words.each do |word|
    result << word if !word.empty? && can_form?(word, word_set)
    word_set[word] = true
  end

  result
end

def can_form?(word, word_set)
  n = word.length
  dp = Array.new(n + 1, false)
  dp[0] = true

  (1..n).each do |i|
    (0...i).each do |j|
      if dp[j] && word_set.key?(word[j...i])
        dp[i] = true
        break
      end
    end
  end

  dp[n]
end
