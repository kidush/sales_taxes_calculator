# Sales Taxes Calculator

A command-line application that calculates sales taxes for a shopping basket and prints a receipt.

## Requirements

- Ruby 3.4+
- Bundler

## Installation

```bash
bundle install
```

## Usage

The application reads input from stdin or from a file. Each line should follow the format:

```
<quantity> <product description> at <price>
```

### Running with a file as argument

```bash
ruby bin/sales_taxes input.txt
```

### Running with stdin redirect

```bash
ruby bin/sales_taxes < input.txt
```

### Running with echo

```bash
echo "2 book at 12.49
1 music CD at 14.99
1 chocolate bar at 0.85" | ruby bin/sales_taxes
```

### Example Output

```
2 book: 24.98
1 music CD: 16.49
1 chocolate bar: 0.85
Sales Taxes: 1.50
Total: 42.32
```

## Running Tests

```bash
bundle exec rspec
```

## Tax Rules

- **Basic sales tax**: 10% on all goods, except books, food, and medical products (exempt)
- **Import duty**: 5% on all imported goods (no exemptions)
- **Rounding**: Tax is rounded up to the nearest 0.05

## Assumptions

- Product descriptions containing "book", "chocolate", "pill", or "headache" are considered exempt from basic tax
- Products with "imported" in the description are subject to import duty
- Input format is always valid and follows the specified pattern
