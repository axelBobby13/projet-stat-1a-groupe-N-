loto <- loto_raw |>
  mutate( #créer/ modifier/suprr colonnes
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

#regardons la col "jour_de_tirage"
levels(as.factor(loto$jour_de_tirage))

#solution pour nettoyer cette variable :
?stringr::str_trim()
loto<- loto %>% 
  mutate(jour_de_tirage = str_trim(jour_de_tirage))

levels(as.factor(loto$jour_de_tirage))

loto %>% 
  select(
    -contains("second_tirage"),
    -date_de_forclusion, -numero_7, -devise, -"...50",
    -contains("codes_gagnants")
  )

names(loto)

aws.s3::s3write_using(
  x = loto,
  FUN = readr::write_delim,
  delim = ";",
  object = "diffusion/projet/input/loto_201911.csv",
  bucket = bucket_name,
  opts = list("region" = ""))







