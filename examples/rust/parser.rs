/// Parse a simple LEVEL: message log line.
pub fn parse_log(line: &str) -> Option<(&str, &str)> {
    let (level, message) = line.split_once(':')?;
    let level = level.trim();
    if !matches!(level, "INFO" | "WARN" | "ERROR" | "DEBUG") { return None; }
    Some((level, message.trim()))
}
#[test]
fn parses_info() { assert_eq!(parse_log("INFO: ready"), Some(("INFO", "ready"))); }
