VERDICT: FIX

# QA review: figshare_collection_4398278 (PLOS ONE S-file xlsx, sheet time_traces -> SNIRF), snapshot f6c1e2a18b

## Summary
The 22 S-file workbooks (pone.0211710.s001-s022) are converted exactly (22/22 data_exact/time_equal), HbT channels
as MISC with unit uM taken from the column names, time from the time column (regular: s001 dt 0.1007 s, s022 0.16 s).
Metadata needs fixes: the licence is not unknown (figshare reports CC BY 4.0 for the article holding the S-files),
the dataset Name carries a duplicated truncated title, and README says there is no per-subject table although
Table 1 (Summary of subjects: Subject #, Sex, Age) is part of the collection.

## Findings

### P1-1 Licence wrong ("unknown" -> CC-BY-4.0)
- Evidence: read-only figshare API, article 7708514 (title = paper title, holds the 22 S-file xlsx; local folder
  7708514/): `license: CC BY 4.0`; article 7708517 (figure) also CC BY 4.0. The collection record itself has no
  licence field, which is why the census said unknown. dataset_description License "unknown"; README "no licence
  stated; private copy, not for redistribution" and known_gaps "no licence stated by the source" are untrue.
- Fix (config): `license` "CC-BY-4.0"; remove the "no licence" README text (generated from licence unknown).

### P2-2 dataset Name has a duplicated, truncated title
- Evidence: Name/README H1 "... in healthy human subjects Frequency-resolv" (census title field = title + start of
  the description). Fix (config): `name` "Frequency-resolved analysis of coherent oscillations of local cerebral blood
  volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects".

### P2-3 Per-subject table exists (Table 1.xls), README says none
- Evidence: collection item 7708556 "Summary of subjects." = `Table 1.xls` with columns Subject #, Sex, Age (y),
  stimulation frequencies, Number of channels, Subject position (Chair/Bed). README Participants: "The release has no
  per-subject demographic table". participants_csv only reads csv/tsv and no xls reader is installed here.
- Fix: NEEDS_CODE (xls -> participants with id_regex on Subject #) or at least a `participants_note` naming Table 1
  and stating that S-file number = subject number is assumed (Table 1 "Number of channels" 8 for the 8-channel
  workbooks s001-s008 is a consistency check to run when it is read).

### P2-4 Systemic and stimulus signals left out
- The time_traces sheet carries cuff (normalized), heart rate (bpm) and blood pressure (mmHg), which are the
  study's driving and reference signals (paper: coherence of [HbT] with arterial pressure). They are stated as not
  converted (known_gaps), but would fit as aux/MISC channels with their stated units. Optional: `stim_from_aux` /
  aux columns if the table reader supports it, else NEEDS_CODE. Keep the gap line if not done.

### P3-5 Wavelengths from paper on HbT-only data
- Notes say probe wavelengths 690/830 nm were taken from the paper. Harmless (channels are HbT, wavelength_nominal
  n/a in channels.tsv); keep the provenance note.

## Checks performed
- Packet, gate report, config, census row; source tree (13 figshare articles; 22 S-file xlsx in 7708514; Table 1.xls
  in 7708556; .tif figures).
- openpyxl on s001 and s022: sheet names, header row, time step regularity; column spelling ':' vs '-' covered by
  `columns` and `channel_regex`.
- channels.tsv sub-01: S<k>_D<k> hbt, MISC, units uM (unit evidence: column header).
- figshare API (read-only GET): collection 4398278 (DOI = paper DOI, so SourceDatasets DOI is correct), article
  licences.
- Table 1.xls inspected via raw string scan (headers only; no values copied).
- Privacy: 0 findings; no identifiers in workbooks (numeric traces only).

## Not covered
- Values of Table 1 (no xls reader), h5py read of outputs, MNE load (coordinator).

## NEEDS_CODE
- xls participants reader (Table 1.xls) or conversion of it to a participants table.
- Optional aux channels (cuff, heart rate, blood pressure) for table readers.

## PROPOSED_CONFIG
```json
{
 "reader": "table",
 "include_regex": "pone\\.0211710\\.s\\d{3}\\.xlsx$",
 "table": {
  "kind": "xlsx",
  "sheet": "time_traces",
  "skiprows": 0,
  "header": true,
  "time_col": "time (s)",
  "time_scale": 1,
  "columns": "^Ch_\\d+[-:] delta \\[Hb[OTR]\\]",
  "kind_map": {
   "HbT": "\\[HbT\\]",
   "HbO": "\\[HbO\\]",
   "HbR": "\\[HbR\\]"
  },
  "channel_regex": "^Ch_(\\d+)[-:]",
  "unit": "uM",
  "unit_source": "column name 'Ch_1- delta [HbT] (micromolar)'"
 },
 "subject_regex": "pone\\.0211710\\.s(\\d{3})\\.xlsx$",
 "task": "cuff",
 "name": "Frequency-resolved analysis of coherent oscillations of local cerebral blood volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects",
 "license": "CC-BY-4.0",
 "table_note": "PLOS ONE S-file workbook, sheet time_traces: time (s), cuff (normalized), heart rate (bpm), blood pressure (mmHg) and Ch_<k>- delta [HbT] (micromolar) columns; other sheets (Ch_<k>_TF) are transfer-function results and are not converted.",
 "participants_note": [
  "The collection includes 'Table 1.xls' (Summary of subjects: subject number, sex, age, stimulation frequencies, number of channels, subject position); it is not converted into participants.tsv. That S-file sNNN belongs to subject NNN of Table 1 is assumed, not stated by the source."
 ],
 "known_gaps": [
  "one S-file per recording; the S-file number is used as subject label (22 files, census participants 22), the file-to-participant mapping is not stated",
  "12-column workbooks (s001-s008) hold 8 channels named 'Ch_<k>: delta [HbT] (micromolar)', the 5-column ones one channel 'Ch_1- delta [HbT] (micromolar)'; both spellings are selected",
  "cuff, heart rate and blood pressure columns are not converted (no events); sampling interval differs between files (census 6.25, 9.93, 12.5 Hz), time is taken from the time column",
  "the 2 .xls and 10 .tif files of the collection are not converted"
 ]
}
```
