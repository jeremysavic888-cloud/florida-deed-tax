# frozen_string_literal: true

# Florida documentary stamp tax on deeds and mortgages.
#
# Rates from the Florida Department of Revenue:
#
# * Deed: $0.70 per $100 of the price, or part of $100
# * Deed in Miami-Dade County, single-family home: $0.60 per $100
# * Deed in Miami-Dade County, anything else: $0.60 plus a $0.45 surtax per $100
# * Mortgage: $0.35 per $100 of the amount secured
#
# The buyer also has title insurance, recording fees and other costs, which
# aren't part of this library. {https://danmarusinhomes.com/tools/florida-closing-cost-calculator/ This closing cost calculator}
# adds up the full bill.
#
# @see https://floridarevenue.com/forms_library/current/gt800014.pdf Florida Department of Revenue, GT-800014
#
# @example A $400,000 house in Broward County with a $300,000 mortgage
#   FloridaDeedTax.deed(400_000)     # => 2800.0
#   FloridaDeedTax.mortgage(300_000) # => 1050.0
module FloridaDeedTax
  # Library version.
  VERSION = "0.1.0"
  # Cents per $100 on a deed outside Miami-Dade.
  DEED_CENTS = 70
  # Cents per $100 on a deed in Miami-Dade.
  MIAMI_DADE_CENTS = 60
  # Extra cents per $100 in Miami-Dade when the property isn't a single-family home.
  MIAMI_DADE_SURTAX_CENTS = 45
  # Cents per $100 on a mortgage.
  MORTGAGE_CENTS = 35

  module_function

  # Tax on the deed.
  # @param price [Numeric] total consideration
  # @param miami_dade [Boolean] the property is in Miami-Dade County
  # @param single_family [Boolean] the property is a single-family residence (only matters in Miami-Dade)
  # @return [Float] dollars
  def deed(price, miami_dade: false, single_family: true)
    cents = miami_dade ? MIAMI_DADE_CENTS : DEED_CENTS
    cents += MIAMI_DADE_SURTAX_CENTS if miami_dade && !single_family
    hundreds(price) * cents / 100.0
  end

  # Tax on a mortgage.
  # @param amount [Numeric] amount secured by the mortgage
  # @return [Float] dollars
  def mortgage(amount)
    hundreds(amount) * MORTGAGE_CENTS / 100.0
  end

  # @api private
  def hundreds(amount)
    raise ArgumentError, "amount must be zero or more" if amount.negative?

    (amount / 100r).ceil
  end
end
