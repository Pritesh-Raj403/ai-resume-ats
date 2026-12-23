# dataset/

Put the project dataset here (the file from the Google Sheets link, downloaded via
File -> Download -> Microsoft Excel (.xlsx) or Comma-separated values (.csv)).

Columns in the dataset: `resume_text`, `job_description`, `match_label`, `match_score`.

This folder is only used by the notebooks in `jupyter notebooks/` (EDA, BERT embeddings,
BERT fine-tuning). The web app itself does not read it, so you can run the app without it.

The notebooks read a CSV named `resumeJD_pairs.csv` (notebook 01) and write
`cleaned_resumeJD_pairs.csv` (read by notebooks 02 and 03). If you downloaded an .xlsx,
save it as CSV with that name, or change the `read_csv` line at the top of notebook 01.
