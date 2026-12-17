// Basis points for Numi, managed by chezmoi (dotfiles).
// 1 bp = 0.01%, so 100 bps = 1%. Restart Numi after changing this file.
//
// A unit only: Numi passes a function's "a; b" arguments as one summed value
// (bpst1(5.25%; 5.5%) saw 1 argument of 10.75), so a two-rate function can't work.
//
//   25 bps in %                 -> 0.25%
//   1.375% in bps               -> 137.5 bps
//   5.25% + 25 bps in %         -> 5.5%
//   (5.5% - 5.25%) in bps       -> 25 bps   (move between two rates)
//   (50 bps in %) of $2000000   -> $10,000  (convert to % first: "50 bps of ..." gives
//                                            no result, and "$2000000 × 50 bps" multiplies the
//                                            raw numbers, giving 100,000,000 bps)
// Tested in Numi 3.37.

numi.addUnit({
    "id": "bps",
    "phrases": "bps, bp, basis point, basis points",
    "baseUnitId": "percent",
    "format": "bps",
    "ratio": 0.01,
});
