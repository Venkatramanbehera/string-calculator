class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    check = ','

    number_strings = numbers
    number_strings = number_strings.gsub("\n", check)
    nums = number_strings.split(check).map(&:to_i)
    nums.inject(0, :+)
  end
end
