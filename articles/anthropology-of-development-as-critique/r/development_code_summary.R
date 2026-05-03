# Development Themes, Migration, and Global Change Summaries
#
# Educational R workflow using synthetic development anthropology coding data.
# This supports interpretive organization; it does not replace ethnographic
# context, participant categories, consent, history, or ethical judgment.

coding_data <- data.frame(
  excerpt_id = c("D001", "D001", "D002", "D002", "D003", "D003", "D004", "D004"),
  code = c("development_discourse", "expert_knowledge", "participation", "policy_practice_gap", "migration", "remittance", "resilience", "environmental_conflict"),
  source_type = c(
    "synthetic_project_report",
    "synthetic_project_report",
    "synthetic_fieldnote",
    "synthetic_fieldnote",
    "synthetic_interview_excerpt",
    "synthetic_interview_excerpt",
    "synthetic_policy_document",
    "synthetic_policy_document"
  ),
  stringsAsFactors = FALSE
)

code_counts <- as.data.frame(table(coding_data$code))
names(code_counts) <- c("code", "count")

source_counts <- as.data.frame(table(coding_data$source_type))
names(source_counts) <- c("source_type", "count")

dir.create("articles/anthropology-of-development-as-critique/outputs", recursive = TRUE, showWarnings = FALSE)

write.csv(
  code_counts,
  "articles/anthropology-of-development-as-critique/outputs/development_code_counts.csv",
  row.names = FALSE
)

write.csv(
  source_counts,
  "articles/anthropology-of-development-as-critique/outputs/development_source_counts.csv",
  row.names = FALSE
)

png("articles/anthropology-of-development-as-critique/outputs/development_code_counts.png", width = 900, height = 600)
barplot(
  code_counts$count,
  names.arg = code_counts$code,
  las = 2,
  main = "Synthetic Development Anthropology Code Summary",
  ylab = "Count"
)
dev.off()
