/// Return the nearest-rank percentile of finite samples.
pub fn percentile(samples: &[f64], p: f64) -> Option<f64> {
    if samples.is_empty() || !(0.0..=100.0).contains(&p)
        || samples.iter().any(|v| !v.is_finite()) { return None; }
    let mut sorted = samples.to_vec();
    sorted.sort_by(f64::total_cmp);
    let rank = ((p / 100.0 * sorted.len() as f64).ceil() as usize)
        .max(1).min(sorted.len());
    Some(sorted[rank - 1])
}
#[test]
fn finds_median_rank() {
    assert_eq!(percentile(&[3.0, 1.0, 2.0], 50.0), Some(2.0));
    assert_eq!(percentile(&[], 50.0), None);
}
