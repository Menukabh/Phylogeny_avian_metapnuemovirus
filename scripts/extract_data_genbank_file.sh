awk '
BEGIN {
    OFS="\t"
    print "accession","length_bp","organism","isolate","host","country","collection_date","isolation_source"
}

/^LOCUS/ {
    length_bp=$3
}

/^VERSION/ {
    accession=$2
}

/  ORGANISM/ {
    organism=$0
    sub(/^  ORGANISM  /,"",organism)
}

/\/isolate=/ {
    isolate=$0
    sub(/^.*\/isolate="/,"",isolate)
    sub(/".*$/,"",isolate)
}

/\/host=/ {
    host=$0
    sub(/^.*\/host="/,"",host)
    sub(/".*$/,"",host)
}

/\/geo_loc_name=/ {
    country=$0
    sub(/^.*\/geo_loc_name="/,"",country)
    sub(/".*$/,"",country)
}

/\/collection_date=/ {
    collection_date=$0
    sub(/^.*\/collection_date="/,"",collection_date)
    sub(/".*$/,"",collection_date)
}

/\/isolation_source=/ {
    isolation_source=$0
    sub(/^.*\/isolation_source="/,"",isolation_source)
    sub(/".*$/,"",isolation_source)
}

/^\/\// {
    print accession,length_bp,organism,isolate,host,country,collection_date,isolation_source

    accession=""
    length_bp=""
    organism=""
    isolate=""
    host=""
    country=""
    collection_date=""
    isolation_source=""
}
' data/avianmeta_only/aMPV_G_raw.gb > data/avianmeta_only/metadata.tsv