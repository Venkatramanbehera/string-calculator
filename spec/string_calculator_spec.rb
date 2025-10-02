require 'string_calculator'

RSpec.describe StringCalculator do
  describe ".add" do

    it "responds to .add" do
      expect(StringCalculator).to respond_to(:add)
    end
  end
end