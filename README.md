[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000944-blue)](https://doi.org/10.82901/nemar.nm000944)

# The effects of interaction quality on neural synchrony during mother-child problem solving

BIDS-NIRS 1.10 conversion of the fNIRS recordings in the OSF release [75fet](https://osf.io/75fet). Mothers and their preschool children were recorded together (hyperscanning) while they solved tangram puzzles cooperatively and individually, with rest phases between tasks.

## Source

- Dataset: https://osf.io/75fet, DOI [10.17605/osf.io/75fet](https://doi.org/10.17605/osf.io/75fet)
- Version converted: the release with OSF project revision date 2026-11-23
- Paper: Nguyen T, Schleihauf H, Kayhan E, Matthes D, Vrticka P, Hoehl S (2020). The effects of interaction quality on neural synchrony during mother-child problem solving. *Cortex* 124:235-249. https://doi.org/10.1016/j.cortex.2019.11.020

Please cite both the OSF release and the paper.

## Licence

CC-BY-4.0. The OSF project states CC BY 4.0 as its licence. The public OSF project log shows that Trinh Nguyen, the first author of the paper, set it on 2026-11-23. The licence applies to the OSF project, which includes the `.nirs` recordings converted here. See `LICENSE`.

The 2020 paper says that the "NIRS, demographics, questionnaire and behavioral data as well as all digital study materials are stored on OSF". It also says that the ethics approval does "not permit public archiving of video data", and that readers seeking access to the data should contact the first author and complete a data sharing agreement. This dataset contains only recordings that the authors made public on OSF. It contains no video.

## Ethics

The approving body was the authors' local ethics committee; the paper refers to it only in those words. Section 2.1 (Participants) states: "Procedures were approved by the local ethics committee." This sentence is quoted in full in `EthicsApprovals`. The paper also states that "mothers gave written consent for both themselves and their children before participating in the study."

## Dataset at a glance

- 78 participants, one SNIRF recording each (78 recordings), task label `problemsolving`.
- 40 dyads: 38 with both members and 2 (dyads 05 and 11) with one member. The `group` column in `participants.tsv` is the dyad number.
- 32 channels per recording: 16 source-detector pairs (8 sources, 8 detectors) at 760 and 850 nm.
- Sampling rate 7.8125 Hz (the paper gives the rounded value 7.81 Hz).
- Total recording duration: 31.37 hours.
- Device: NIRx NIRScout 8-16.
- Raw light intensity. The conversion did not filter, resample, crop or rescale the signals.

## Files converted and not converted

The release holds 85 Homer `.nirs` recordings; 78 were converted to SNIRF 1.1. The other seven have no readable MATLAB file header. Two `.mat` recordings were not converted because the release does not say whether they hold raw or processed intensity.

The original release files are not part of this dataset. Questionnaire, demographic, behavioural and wavelet-coherence tables, stimulus scripts and tangram templates remain available from OSF.

## Privacy

Participant labels are the study codes used in the public release file names; they contain no names or initials. The BIDS files give no acquisition dates.

## Events

There are 1192 events. They are the onsets in the marker matrix of each source file. The release does not say which condition each marker column stands for, so `condition_1` to `condition_6` are marker column numbers within one recording, and the same label can mean different conditions in different dyads. Durations are not available (`n/a`).

The Presentation scripts `CARE_1212_.sce`, `CARE_1221_.sce` and `CARE_2121_.sce` in the OSF release send port codes 10 (instruction screens), 11 (cooperative puzzle), 12 (individual puzzle), 13 (rest) and 14 (conversation). The release does not link these codes to the marker columns, so they are not used as labels here. The paper gives the planned durations: 120 s per puzzle task, 80 s per rest and 240 s for the final conversation.

## Known limitations

- The release does not say which member of a dyad (`a` or `b`) is the mother.
- The paper analyses 42 dyads (84 people); the converted files cover 40 dyads (78 people).
- Optode positions are template positions from the source files, not measured on participants.

## Directory layout

- `sub-*/nirs/`: recordings with channel, event, optode and coordinate files.
- `code/`: conversion code, processing configuration and quality-check records; see `code/README`.
- `derivatives/neuralreport/`: automated metadata and timeline report. It did not run a signal analysis.
- `CHANGES`: version history.
