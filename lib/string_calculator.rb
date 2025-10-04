class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    check = ','
    number_strings = numbers

    if numbers.start_with?("//")
      header, number_strings = numbers.split("\n", 2)
      check = header[2..-1]
    end

    number_strings = number_strings.gsub("\n", check)
    nums = number_strings.split(check).map(&:to_i)

    negatives = nums.select { |n| n < 0 }
    raise "negative numbers not allowed #{negatives.join(',')}" if negatives.any?

    nums.inject(0, :+)
  end
end
