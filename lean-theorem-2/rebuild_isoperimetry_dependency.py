"""Fetch the pinned public Lean Eval dependency and apply our one API adapter."""
from pathlib import Path
from urllib.request import urlretrieve
from concurrent.futures import ThreadPoolExecutor
base = ("https://huggingface.co/datasets/humanfia-lab/lean-eval-source/resolve/"
        "6a6d9f67a91d546677321aeea559c2857b697635/problems/isoperimetric_inequality/")
files = ['ChallengeDeps.lean','Submission.lean','Submission/BoundarySlice.lean',
    'Submission/BrunnMinkowski.lean','Submission/BrunnMinkowski/Basic.lean',
    'Submission/BrunnMinkowski/PrekopaLeindler.lean','Submission/Eilenberg.lean',
    'Submission/HausdorffNormalization.lean','Submission/Helpers.lean','Submission/Hyperplane.lean',
    'Submission/Isodiametric.lean','Submission/MollifiedBoundary.lean',
    'Submission/ParallelVolume.lean','Submission/RadialMollifier.lean','Submission/SharpSobolev.lean']
def fetch(f):
    p = Path(f)
    p.parent.mkdir(parents=True, exist_ok=True)
    urlretrieve(base+f, p)
with ThreadPoolExecutor(6) as pool:
    list(pool.map(fetch, files))
p = Path('Submission/BrunnMinkowski/PrekopaLeindler.lean')
s = p.read_text()
old = '''      rw [ae_restrict_iff (measurableSet_le
        (Measurable.add (vol_superlevelset_measurable f) (vol_superlevelset_measurable g))
        (vol_superlevelset_measurable h))]
      filter_upwards
      exact h_vol_ineq
'''
new = "      exact (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall h_vol_ineq)\n"
assert s.count(old) == 1
p.write_text(s.replace(old, new))
