test_that("tutorials can be found", {
  skip_if(nrow(learnr2::available_tutorials(package = "think.bayes")) == 0,
          "No tutorials yet")
  expect_gt(nrow(learnr2::available_tutorials(package = "think.bayes")), 0)
})

tutorial_names <- function() {
  learnr2::available_tutorials(package = "think.bayes")$name
}

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "think.bayes")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

shared_files <- function(lines) {
  text <- paste(lines, collapse = " ")
  m <- regmatches(text, gregexpr(
    'system\\.file\\(\\s*"tutorials",\\s*"[^"]+",\\s*"data",\\s*"[^"]+"', text
  ))[[1]]
  data.frame(
    home = sub('.*"tutorials",\\s*"([^"]+)".*', "\\1", m),
    file = sub('.*"data",\\s*"([^"]+)"$', "\\1", m)
  )
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "think.bayes")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_true(all(tutorials$format == "quarto"))
})

test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "think.bayes")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran()
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "think.bayes", render = !is.null(quarto::quarto_path())
  ))
})

test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "think.bayes")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("think.bayes", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

test_that("tutorials acknowledge the book's license", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    expect_true(any(grepl("CC BY-NC-SA 4.0 license", tutorial_lines(name), fixed = TRUE)),
                label = paste(name, "acknowledges the book's license"))
  }
})

test_that("tutorial data files exist, are used, and are documented", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "think.bayes")
    lines <- tutorial_lines(name)
    refs <- unique(unlist(regmatches(
      lines, gregexpr("data/[A-Za-z0-9_.-]+\\.[A-Za-z0-9]+", lines)
    )))
    refs <- setdiff(refs, "data/README.txt")
    files <- setdiff(list.files(file.path(dir, "data")), "README.txt")

    written <- vapply(refs, function(ref) {
      any(grepl(paste0("(write_[a-z_]+|ggsave|saveRDS)\\(.*\"",
                       gsub(".", "\\.", ref, fixed = TRUE), "\""), lines))
    }, logical(1))
    shared <- refs %in% paste0("data/", shared_files(lines)$file)
    for (ref in refs[!written & !shared]) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("data/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
    if (length(files) > 0) {
      expect_true(file.exists(file.path(dir, "data", "README.txt")),
                  label = paste(name, "documents its data"))
    }
  }
})

test_that("every download URL points at a file in a tutorial's data/", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")
  prefix <- "https://github.com/learnr2-tutorials/think.bayes/raw/refs/heads/main/inst/tutorials/"
  pattern <- paste0("https://[^ )`\"]*",
                    gsub(".", "\\.", "think.bayes", fixed = TRUE),
                    "[^ )`\"]*/data/[^ )`\"]+")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    urls <- unique(unlist(regmatches(lines, gregexpr(pattern, lines))))
    for (url in urls) {
      expect_true(startsWith(url, prefix), label = url)
      home <- sub("/.*", "", substring(url, nchar(prefix) + 1))
      file <- system.file("tutorials", home, "data", basename(url),
                          package = "think.bayes")
      expect_true(nzchar(file), label = paste(url, "exists"))
    }
  }
})

test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    contents <- paste(tutorial_lines(name), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})

test_that("screenshot questions accept an image", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    text <- paste(tutorial_lines(name), collapse = "\n")
    calls <- unlist(regmatches(
      text, gregexpr("learnr2::question\\(\n.*?\n\\)\n", text, perl = TRUE)
    ))
    shots <- calls[grepl("screenshot", calls)]
    expect_true(all(grepl("allow_image = TRUE", shots, fixed = TRUE)),
                label = paste(name, "screenshot questions set allow_image"))
  }
})

test_that("answer chunks set no hidden figure size", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    expect_false(any(grepl("^#\\| fig-(width|height):", lines)),
                 label = paste(name, "sets a hidden figure size"))
  }
})

test_that("a shared data file exists in the tutorial that ships it", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    shared <- shared_files(tutorial_lines(name))
    for (i in seq_len(nrow(shared))) {
      file <- system.file("tutorials", shared$home[i], "data", shared$file[i],
                          package = "think.bayes")
      expect_true(nzchar(file),
                  label = paste(name, "copies", shared$home[i], shared$file[i]))
    }
  }
})
