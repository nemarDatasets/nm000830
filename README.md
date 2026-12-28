[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000830-blue)](https://doi.org/10.82901/nemar.nm000830)

# Frequency-resolved analysis of coherent oscillations of local cerebral blood volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects

Derivative BIDS-NIRS copy of a public fNIRS release: 22 participants, 22 SNIRF recordings, one per participant, 10.175 h in total. The release holds total-haemoglobin concentration changes (delta [HbT]), not measured light intensities, so `DatasetType` is `derivative`. The released values are stored unchanged.

## Source

- Data record: Figshare article 7708514, version 1, "Frequency-resolved analysis of coherent oscillations of local cerebral blood volume, measured with near-infrared spectroscopy, and systemic arterial pressure in healthy human subjects". https://plos.figshare.com/articles/dataset/Frequency-resolved_analysis_of_coherent_oscillations_of_local_cerebral_blood_volume_measured_with_near-infrared_spectroscopy_and_systemic_arterial_pressure_in_healthy_human_subjects/7708514
- DOI of the data record: Figshare lists https://doi.org/10.1371/journal.pone.0211710 for this article. It is the same DOI as the paper, because PLOS deposits supporting information under the paper DOI; the article number 7708514 and version 1 identify the data record.
- Authors: Kristen T. Tgavalekos, Thao Pham, Nishanth Krishnamurthy, Angelo Sassaroli, Sergio Fantini.
- Associated paper: Tgavalekos et al. (2019), PLOS ONE, https://doi.org/10.1371/journal.pone.0211710

## License

CC BY 4.0, as stated by the Figshare record. The full text is in `LICENSE`. Reuse must credit the authors above.

## Ethics

The paper states: "The Tufts University Institutional Review Board approved the experimental protocol, and the subjects provided written informed consent prior to the experiment."

## Privacy

`participants.tsv` holds participant labels only. The SNIRF files and sidecars carry no names or acquisition dates. The current version contains no spreadsheets, images or documents. Earlier commits held the public Figshare files (22 workbooks, 10 figure TIFFs and 2 tables), three quality-control plots and the open-access paper PDF; these were removed and remain available from Figshare and PLOS.

## Contents

- Task `cuff`: cyclic inflation and deflation of pneumatic thigh cuffs at frequencies of 0.04-0.20 Hz.
- Channels: 78 in total, HbT in micromolar, BIDS type MISC. 8 recordings have 8 channels (`sub-01` to `sub-08`) and 14 have 1 channel (`sub-09` to `sub-22`).
- Sampling frequency of the released signals: 9.93 Hz in 11 recordings (9.9306 in the sidecars), 12.5 Hz in 10 and 6.25 Hz in 1. The paper text does not state an acquisition rate.
- Device: ISS OxiplexTS (10 participants) or ISS Imagent (12 participants), wavelengths 690 and 830 nm, source-detector distance 35 mm, probe on the forehead over the prefrontal cortex, according to the paper.
- Events: none. The release carries no event markers.
- `code/` holds the conversion, processing, review and quality-control files. `derivatives/neuralreport/` holds a per-recording signal check computed with h5py.

## Scope of the conversion

- Converted: the time, and the `Ch_<k>` delta [HbT] columns, of sheet `time_traces` in all 22 workbooks (one per participant).
- Not converted: the cuff, heart-rate and blood-pressure columns, the transfer-function sheets (`Ch_<k>_TF`), the 10 figures and the 2 summary tables. Get them from the Figshare source.
- No signal was filtered, resampled, cropped or rescaled during conversion.

## Known limitations

- The release gives no optode positions. `optodes.tsv` coordinates are n/a and the SNIRF positions are NaN. Source and detector indices are channel numbers of the export, not optode identities.
- `mne.io.read_raw_snirf` does not open these files because MNE-Python has no HbT channel type. Read them with h5py or a SNIRF library.
- The paper's demographic table is not copied into `participants.tsv`.
