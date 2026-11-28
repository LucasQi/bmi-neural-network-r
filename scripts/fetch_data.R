# Run from the repository root. The commit-pinned mirror matches the course CSV.
fetch_data <- function() {
  destination <- "data/Final_data.csv"
  checksum <- "4a2e18be0b46241899846399489968a8ca81c77a7f3e5518393680c5a771734a"
  verify <- function(path) {
    if (digest::digest(file = path, algo = "sha256") != checksum) {
      stop("Unexpected SHA-256 for ", path, ". See data/readme.txt.")
    }
  }

  if (file.exists(destination)) {
    verify(destination)
    message("Verified ", destination)
    return(invisible())
  }

  url <- paste0("https://raw.githubusercontent.com/Mervenrdmn/SupervisedLearning-LifeStyleData/",
                "9732d17fcc7e53a431e4febf0db343a32891cd60/Final_data.csv")
  temporary <- tempfile(tmpdir = "data")
  on.exit(unlink(temporary))
  download.file(url, temporary, mode = "wb")
  verify(temporary)
  if (!file.rename(temporary, destination)) stop("Could not save ", destination)
  message("Downloaded and verified ", destination)
}

fetch_data()
