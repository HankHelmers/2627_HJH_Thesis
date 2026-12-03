

INPUT_VCF="../../data/raw_input/Ebrahimi_3_3_2026_prepared/renamed_pure_jc_ja.vcf"

# Calculate HWE p-values for all sites
vcftools --vcf $INPUT_VCF --hardy --out hwe_results

# Count total SNPs tested (subtracting 1 for the header line)
wc -l < hwe_results.hwe | awk '{print "Total tested:", $1 - 1}'

# Count SNPs failing HWE at p < 0.05 (Column 6 is P_HWE)
awk 'NR>1 && $6 < 0.05 {count++} END {print "Failing HWE (p < 0.05):", count+0}' hwe_results.hwe
 