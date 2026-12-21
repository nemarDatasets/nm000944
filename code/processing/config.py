# MNE-BIDS-Pipeline-style settings for osf_75fet (Created with the conversion workflow; edit for your analysis).
# Run: python code/processing/fnirs_pipeline.py --config code/processing/config.py

bids_root = '../..'                 # this deposit's root, relative to this file
deriv_root = None                   # default: <bids_root>/derivatives/fnirs-pipeline
subjects = 'all'
sessions = 'all'
task = 'problemsolving'
runs = 'all'
conditions = ['condition_1', 'condition_4', 'condition_3', 'condition_5', 'condition_2', 'condition_6']   # trial_type values in events.tsv
task_is_rest = False
epochs_tmin = -5.0
epochs_tmax = 15.0
baseline = (None, 0)
l_freq = 0.01
h_freq = 0.5
sci_threshold = 0.5                 # scalp-coupling index; only applied to raw intensity / OD data
tddr = True
ppf = 6.0
short_channel_regression = False   # needs mne-nirs; no short channels found by code/qc
reject = None
hb_already = False                 # True: the files hold HbO/HbR already (OD / Beer-Lambert steps skipped)
n_jobs = 1
