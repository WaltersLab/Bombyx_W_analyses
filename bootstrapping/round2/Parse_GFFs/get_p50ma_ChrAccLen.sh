echo "chromosome	contig	length" > p50ma_ChrAccLen.tsv

grep AP0 p50ma_GCF_030269925.1_assembly_report.txt | \
cut -f3,5,9 >> p50ma_ChrAccLen.tsv