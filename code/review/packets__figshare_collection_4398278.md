# Review packet: figshare_collection_4398278

- cid: figshare_collection:4398278 | family: table | census format: generic:xlsx | device: unknown | licence: unknown | census hours 10.18 | census participants 22
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/figshare_collection_4398278/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/ca02b73ce3/scripts/fnirs_bids (commit ca02b73ce3)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/ca02b73ce3/scripts/fnirs_bids/configs/figshare_collection_4398278.json

## Gate report
```json
{
 "id": "figshare_collection_4398278",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 661,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 440,
   "warning:JSON_KEY_RECOMMENDED": 199,
   "warning:EVENTS_TSV_MISSING": 22
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 22,
  "ok": 22,
  "data_exact": 22,
  "n_times_ok": 22,
  "time_equal": 22,
  "mne_ok": 0
 },
 "events": {
  "expected": 0,
  "tsv": 0,
  "src_stim_rows": 0,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0,
  "onsets_beyond_recording": 0,
  "onset_unparsable": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 115,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 115,
 "bytes": 18050377,
 "subjects": 22,
 "hours": 10.175,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 22, 'duplicates_by_fingerprint': 0}; selected 22; ok 22; fail 0; subjects 22 (census measured 22); hours 10.175; subject rules {'regex': 22}
- errors: 0
- first and last recordings (of 22):
  - {"bids": "sub-01/nirs/sub-01_task-cuff_nirs.snirf", "n_times_src": 11461, "n_times_out": 11461, "n_ch_src": 8, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 9.9306, "duration_s": 1154.11, "pos_dim": 0, "mne_ok": false, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "probe wavelengths [690.0, 830.0] nm (hemoglobin-only source file) from paper: paper: 2. Methods > 2.2 Experimental protocol and data acquisition | Europe PMC "], "types": {"MISC": 8}}
  - {"bids": "sub-02/nirs/sub-02_task-cuff_nirs.snirf", "n_times_src": 30977, "n_times_out": 30977, "n_ch_src": 8, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 9.9306, "duration_s": 3119.35, "pos_dim": 0, "mne_ok": false, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "probe wavelengths [690.0, 830.0] nm (hemoglobin-only source file) from paper: paper: 2. Methods > 2.2 Experimental protocol and data acquisition | Europe PMC "], "types": {"MISC": 8}}
  - {"bids": "sub-03/nirs/sub-03_task-cuff_nirs.snirf", "n_times_src": 31004, "n_times_out": 31004, "n_ch_src": 8, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 9.9306, "duration_s": 3122.07, "pos_dim": 0, "mne_ok": false, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "probe wavelengths [690.0, 830.0] nm (hemoglobin-only source file) from paper: paper: 2. Methods > 2.2 Experimental protocol and data acquisition | Europe PMC "], "types": {"MISC": 8}}
  - {"bids": "sub-21/nirs/sub-21_task-cuff_nirs.snirf", "n_times_src": 12456, "n_times_out": 12456, "n_ch_src": 1, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 12.5, "duration_s": 996.48, "pos_dim": 0, "mne_ok": false, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "probe wavelengths [690.0, 830.0] nm (hemoglobin-only source file) from paper: paper: 2. Methods > 2.2 Experimental protocol and data acquisition | Europe PMC "], "types": {"MISC": 1}}
  - {"bids": "sub-22/nirs/sub-22_task-cuff_nirs.snirf", "n_times_src": 14180, "n_times_out": 14180, "n_ch_src": 1, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 6.25, "duration_s": 2268.8, "pos_dim": 0, "mne_ok": false, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "probe wavelengths [690.0, 830.0] nm (hemoglobin-only source file) from paper: paper: 2. Methods > 2.2 Experimental protocol and data acquisition | Europe PMC "], "types": {"MISC": 1}}
- aggregates over recordings: {'data_exact': 22, 'time_equal': 22, 'mne_ok': 0, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 22, 'events_from_reader_stim': 22}

## Tree (top level + first subject; tree total 115 files)
- .git
- .gitignore
- .nemar
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-02
- sub-03
- sub-04
- sub-05
- sub-06
- sub-07
- sub-08
- sub-09
- sub-10
- sub-11
- sub-12
- sub-13
- sub-14
- sub-15
- sub-16
- sub-17

## dataset_description.json
```
{
  "Name": "Frequency-resolved analysis of coherent oscillations of local cerebral blood volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Kristen T. Tgavalekos",
    "Thao Pham",
    "Nishanth Krishnamurthy",
    "Angelo Sassaroli",
    "Sergio Fantini"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.1371/journal.pone.0211710"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "ca02b73ce3",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.1371/journal.pone.0211710"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1371/journal.pone.0211710)."
}

```
## participants.tsv
```
participant_id
sub-01
sub-02
sub-03
sub-04
sub-05
sub-06
sub-07
sub-08
sub-09
sub-10
sub-11
sub-12
sub-13
sub-14
sub-15
sub-16
sub-17
sub-18
sub-19
sub-20
sub-21
sub-22

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Frequency-resolved analysis of coherent oscillations of local cerebral blood volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

We report a study on twenty-two healthy human subjects of the dynamic relationship between cerebral hemoglobin concentration ([HbT]), measured with near-infrared spectroscopy (NIRS) in the prefrontal cortex, and systemic arterial blood pressure (ABP), measured with finger plethysmography. [HbT] is [...]

## Source

- Repository: figshare (figshare_collection:4398278)
- Dataset DOI: https://doi.org/10.1371/journal.pone.0211710
- Creators (repository metadata): Kristen T. Tgavalekos; Thao Pham; Nishanth Krishnamurthy; Angelo Sassaroli; Sergio Fantini
- Publication year: 2019
- Licence stated by the source: CC-BY-4.0
- Associated paper: doi:10.1371/journal.pone.0211710 (Frequency-resolved analysis of coherent oscillations of local cerebral blood volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects) [paper link (confirmed, repo;title)]

## Contents of this copy

- Recordings converted: 22 of 22 selected (table files in the release); subjects: 22; total duration: 10.175 h.
- fNIRS recording files found by the census, by format: {'table': 22}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'tif': 10, 'xls': 2}. They stay available from the source repository.
- Tasks (BIDS task labels): cuff.
- BIDS channel types in the converted files (channel count over all runs): {'MISC': 78}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 22 converted subjects. Only participant_id is given as a column; see the notes below for what the release states about the participants.
- The collection includes 'Table 1.xls' (Summary of subjects: subject number, sex, age, stimulation frequencies, number of channels, subject position); it is not converted into participants.tsv. That S-file sNNN belongs to subject NNN of Table 1 is assumed, not stated by the source.

## Conversion

- signal tables were written to SNIRF 1.1. Hemoglobin columns became processed channels (SNIRF dataType 99999 with dataTypeLabel HbO/HbR/HbT; BIDS types NIRSCWHBO/NIRSCWHBR, HbT as MISC); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a).
- PLOS ONE S-file workbook, sheet time_traces: time (s), cuff (normalized), heart rate (bpm), blood pressure (mmHg) and Ch_<k>- delta [HbT] (micromolar) columns; other sheets (Ch_<k>_TF) are transfer-function results and are not converted.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 0 of 22 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: probe wavelengths [690.0, 830.0] nm (hemoglobin-only source file) from paper: paper: 2. Methods > 2.2 Experimental protocol and data acquisition | Europe PMC ; signal table without a probe layout: source/detector indices are the table channel numbers.

## Known issues

- 22 of 22 converted files do not open with mne.io.read_raw_snirf (MNE-Python): HbT (or another processed type) is in the main SNIRF data block and mne.io.read_raw_snirf reads only optical density or HbO/HbR there (the BIDS validator accepts them).
- The release holds only total haemoglobin changes (delta [HbT], micromolar) and no HbO/HbR or raw intensity, so no SNIRF layout opens in MNE-Python: MNE reads processed data only as optical density or HbO/HbR and has no HbT channel type. The HbT values are stored as released (dataTypeLabel HbT, BIDS type MISC) and open with any SNIRF/HDF5 reader.

## Optode positions

- The converted recording files carry no optode positions. Probe layouts or positions kept in other files of the release (for example probeInfo.mat or layout files) are not converted; optodes.tsv lists the optodes with n/a coordinates.
- Census position class: (e) none.

## Events

- 0 events over all runs.
- The fNIRS files of this release carry no event markers.

## Known gaps

- one S-file per recording; the S-file number is used as subject label (22 files, census participants 22), the file-to-participant mapping is not stated.
- 12-column workbooks (s001-s008) hold 8 channels named 'Ch_<k>: delta [HbT] (micromolar)', the 5-column ones one channel 'Ch_1- delta [HbT] (micromolar)'; both spellings are selected.
- cuff, heart rate and blood pressure columns are not converted (no events); sampling interval differs between files (census 6.25, 9.93, 12.5 Hz), time is taken from the time column.
- the 2 .xls and 10 .tif files of the collection are not converted.


```
## sample sub-01/nirs/sub-01_task-cuff_nirs.json
```
{
  "TaskName": "cuff",
  "SamplingFrequency": 9.9306,
  "NIRSChannelCount": 0,
  "NIRSSourceOptodeCount": 8,
  "NIRSDetectorOptodeCount": 8,
  "RecordingDuration": 1154.11,
  "RecordingType": "continuous",
  "MiscChannelCount": 8
}

```
## sample sub-01/nirs/sub-01_task-cuff_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 hbt	MISC	S1	D1	n/a	uM	good
S2_D2 hbt	MISC	S2	D2	n/a	uM	good
S3_D3 hbt	MISC	S3	D3	n/a	uM	good
S4_D4 hbt	MISC	S4	D4	n/a	uM	good
S5_D5 hbt	MISC	S5	D5	n/a	uM	good
S6_D6 hbt	MISC	S6	D6	n/a	uM	good
S7_D7 hbt	MISC	S7	D7	n/a	uM	good
S8_D8 hbt	MISC	S8	D8	n/a	uM	good

```
## sample sub-01/nirs/sub-01_task-cuff_events.tsv
```

```
## sample sub-01/nirs/sub-01_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
D1	detector	n/a	n/a	n/a	n/a	n/a	n/a
D2	detector	n/a	n/a	n/a	n/a	n/a	n/a
D3	detector	n/a	n/a	n/a	n/a	n/a	n/a
D4	detector	n/a	n/a	n/a	n/a	n/a	n/a
D5	detector	n/a	n/a	n/a	n/a	n/a	n/a
D6	detector	n/a	n/a	n/a	n/a	n/a	n/a
D7	detector	n/a	n/a	n/a	n/a	n/a	n/a
D8	detector	n/a	n/a	n/a	n/a	n/a	n/a

```
## sample sub-01/nirs/sub-01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
