/// A cursor that reads big-endian integers without advancing on failure.
pub struct ByteCursor<'a> {
    remaining: &'a [u8],
}

impl<'a> ByteCursor<'a> {
    pub fn new(input: &'a [u8]) -> Self {
        Self { remaining: input }
    }

    pub fn remaining(&self) -> usize {
        self.remaining.len()
    }

    pub fn read_u16(&mut self) -> Option<u16> {
        let bytes = self.remaining.get(..2)?;
        let value = u16::from_be_bytes([bytes[0], bytes[1]]);
        self.remaining = &self.remaining[2..];
        Some(value)
    }

    pub fn read_u32(&mut self) -> Option<u32> {
        let bytes = self.remaining.get(..4)?;
        let value = u32::from_be_bytes([bytes[0], bytes[1], bytes[2], bytes[3]]);
        self.remaining = &self.remaining[4..];
        Some(value)
    }
}

#[test]
fn reads_and_preserves_cursor_on_failure() {
    let mut cursor = ByteCursor::new(&[0, 5, 0, 0, 0, 9, 255]);
    assert_eq!(cursor.read_u16(), Some(5));
    assert_eq!(cursor.read_u32(), Some(9));
    assert_eq!(cursor.read_u16(), None);
    assert_eq!(cursor.remaining(), 1);
}
