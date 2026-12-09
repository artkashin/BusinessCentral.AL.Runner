FormatLengthDateWidthNine => {
    id: "format-length-date-width-nine",
    assumed: "Standard Format 0 at positive width nine pads an undefined Date to nine spaces, or prefixes one space to an eight-character non-closing Date.",
    tests: "The FLN Date Lengths probe asserts literal and record-field calls on native BC.",
    probe: "Pin both Date shapes through the Format Length Dates probe.",
    awaiting: Awaiting {
        issues: &[8389],
        cases: &["no-open-probe:format-length-date-width-nine"],
        since: "2026-12-09",
    },
}
