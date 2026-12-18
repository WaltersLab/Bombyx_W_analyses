library("BootstrapBombyxRepeats")
library("GenomicRanges")

# GFF for mandarina data, i.e. Sakado Z+A & p50ma W
ingff <- "Bmandarina_RepeatMasking.gff.gz"
inChr <- "Bmand_ChrAccLen.tsv"


bmRepeats <- read_repeatmasker_gff(gff_file = ingff)

bmChroms <- read.delim(file = inChr)


# Filter repeats to exclude low-complexity and include ONLY repeats
# in the library.
repType <- read.delim(file = "../Bombyx_repeats_library_v4_Repeatclassifier.tsv",
                      col.names = c("repeat_family", "repeat_class", "subclass"))

bmRepeats <- bmRepeats[
  S4Vectors::mcols(bmRepeats)$repeat_family %in% repType$repeat_family
]



# create a look-up vector with `Chr` values and Accession names
lookupVec <- setNames(nm = bmChroms$contig ,
                      object = paste0("Chr",bmChroms$chromosome) )

# now rename the sequences with appropriate BioC command, 
# which updates seqlevels metadata in GRanges object
bmRepeats <- GenomeInfoDb::renameSeqlevels(bmRepeats, lookupVec)

# Also create a chrom-lengths vector for use with functions
bmChrLengths <- setNames(object = bmChroms$length ,
                         nm = paste0("Chr",bmChroms$chromosome) )


# Resolve Repeats
bmSysTime <- system.time(
  bmResolved <- resolve_repeat_overlaps(
    repeats = bmRepeats,
    score_col = "score",
    family_col = "repeat_family",
    mc.cores = 18,
    verbose = TRUE
  )
)

print(bmSysTime)

save(bmResolved, file = "Bmand_Repeats_Resolved_r2.Rda")


