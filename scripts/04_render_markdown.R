# markdown 폴더의 R Markdown 파일을 HTML로 렌더
if (!requireNamespace("rmarkdown", quietly = TRUE)) {
  stop("패키지 'rmarkdown'이 필요합니다. scripts/00_setup.R 를 먼저 실행하세요.", call. = FALSE)
}
if (!requireNamespace("here", quietly = TRUE)) {
  stop("패키지 'here'이 필요합니다.", call. = FALSE)
}

rmd_dir <- here::here("markdown")
rmd_files <- list.files(rmd_dir, pattern = "\\.Rmd$", full.names = TRUE)

if (length(rmd_files) == 0) {
  message("markdown/ 폴더에 .Rmd 파일이 없습니다.")
} else {
  for (f in rmd_files) {
    rmarkdown::render(f, quiet = TRUE)
    message("렌더 완료: ", basename(f), " -> ", sub("\\.Rmd$", ".html", basename(f)))
  }
}
