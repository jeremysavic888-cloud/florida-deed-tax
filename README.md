# florida_deed_tax

Ruby code for Florida's documentary stamp tax on deeds and mortgages, with the separate Miami-Dade rates.

## Use

```ruby
require "florida_deed_tax"

FloridaDeedTax.deed(400_000)                                          # => 2800.0
FloridaDeedTax.deed(400_000, miami_dade: true)                        # => 2400.0
FloridaDeedTax.deed(400_000, miami_dade: true, single_family: false)  # => 4200.0
FloridaDeedTax.mortgage(300_000)                                      # => 1050.0
```

The state counts any part of $100 as a full $100, and so does this code.

## What it doesn't do

The intangible tax on mortgages, title insurance, recording fees and unsecured notes aren't included. To see the whole bill, use the [Florida closing cost calculator](https://danmarusinhomes.com/tools/florida-closing-cost-calculator/) or the [doc stamp calculator](https://danmarusinhomes.com/tools/florida-doc-stamp-calculator/).

## Source

- [Florida Department of Revenue, GT-800014](https://floridarevenue.com/forms_library/current/gt800014.pdf)

Rates checked December 2026. This is an estimate, not tax advice. MIT license.
