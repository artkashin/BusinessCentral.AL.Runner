ReportFiveIndependentDatasetApps => {
    id: "report-five-independent-dataset-apps",
    assumed: "Five independent apps with one dataset extension each apply in app-ID text order for report execution. Their changes add columns or data items and run report or data-item triggers.",
    tests: "The RPT Order Rule Tests probe observes the dataset and trigger order on native BC.",
    probe: "Pin the five-app report dataset and trigger order through the independent report extensions probe.",
    awaiting: Awaiting {
        issues: &[],
        cases: &["no-open-probe:report-five-independent-dataset-apps"],
        since: "2026-12-09",
    },
}
