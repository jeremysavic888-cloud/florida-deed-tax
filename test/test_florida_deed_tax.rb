# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/florida_deed_tax"

class TestFloridaDeedTax < Minitest::Test
  F = FloridaDeedTax

  def test_deeds
    assert_equal 1_400, F.deed(200_000)
    assert_equal 1_200, F.deed(200_000, miami_dade: true)
    assert_equal 2_100, F.deed(200_000, miami_dade: true, single_family: false)
  end

  def test_part_of_100_counts_as_100
    assert_equal 1_400.70, F.deed(200_001)
  end

  def test_mortgage
    assert_equal 1_050, F.mortgage(300_000)
  end
end
