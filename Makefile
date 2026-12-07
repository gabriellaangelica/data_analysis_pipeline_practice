# Makefile for the book word count analysis pipeline

.PHONY: all clean

# Run the complete analysis pipeline
all: report/count_report.html

# Count words for each book
results/%.dat: data/%.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=$< --output_file=$@

# Create plots for each book
results/figure/%.png: results/%.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=$< --output_file=$@

# Generate the HTML report
report/count_report.html: results/figure/isles.png results/figure/abyss.png results/figure/last.png results/figure/sierra.png report/count_report.qmd
	quarto render report/count_report.qmd

# Remove generated files
clean:

clean:
	rm -f results/isles.dat results/abyss.dat results/last.dat results/sierra.dat
	rm -f results/figure/isles.png results/figure/abyss.png results/figure/last.png results/figure/sierra.png
	rm -f report/count_report.html
	rm -rf report/count_report_files/