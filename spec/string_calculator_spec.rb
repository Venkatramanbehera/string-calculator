require 'string_calculator'

RSpec.describe StringCalculator do
  describe ".add" do

    it "responds to .add" do
      expect(StringCalculator).to respond_to(:add)
    end

    it "returns 0 for empty input" do
      expect(StringCalculator.add("")).to eq(0)
    end

    it "returns the number for single value" do
      expect(StringCalculator.add("1")).to eq(1)
    end

    it 'returns the sum for two numbers' do 
      expect(StringCalculator.add("1,2")).to eq(3)
    end

    it 'returns sum for any amount of numbers' do
      expect(StringCalculator.add("1,2,3")).to eq(6)
    end

    it "handles newlines between numbers" do
      expect(StringCalculator.add("1\n2,3")).to eq(6)
    end
    it "throws error for negatives" do
      expect { StringCalculator.add("-1,2") }.to raise_error("negative numbers not allowed -1")
    end
    it "handles custom delimiter ;" do
      expect(StringCalculator.add("//;\n1;2")).to eq(3)
    end
  end
end
