Table Artist [note: 'Исполнитель музыкального трека'] {
  id long [pk]
}

Table ComposerStream [note: 'Стрим композитора'] {
  id long [pk]
}

Table Genre [note: 'Музыкальный жанр'] {
  id long [pk]
}

Table Review [note: 'Результат разбора трека композитором'] {
  id long [pk]
  track_id long [ref: > Track.id]
  review_order_id long [ref: - ReviewOrder.id]
  composer_stream_id long [ref: > ComposerStream.id]
}

Table ReviewOrder [note: 'Заказ разбора трека'] {
  composer_stream_id long [ref: > ComposerStream.id]
  track_id long [ref: > Track.id]
  id long [pk]
}

Table Track [note: 'Музыкальный трек'] {
  id long [pk]
  user_nickname_id uuid [ref: > UserNickname.id]
}

Table Transaction [note: 'Операция по счету'] {
  id long [pk]
  review_order_id long [ref: > ReviewOrder.id]
  user_account_id uuid [ref: > UserAccount.id]
}

Table User [note: 'Пользователь'] {
  id uuid [pk]
}

Table UserAccount [note: 'Счет псевдонима пользователя'] {
  id uuid [pk]
  user_nickname_id uuid [ref: - UserNickname.id]
}

Table UserNickname [note: 'Псевдоним пользователя'] {
  id uuid [pk]
  user_id uuid [ref: > User.id]
}

Table UserTrackRating [note: 'Пользовательская оценка'] {
  id long [pk]
  track_id long [ref: > Track.id]
  user_id uuid [ref: > User.id]
}


Ref UserNicknameReviewOrder: UserNickname.id <> ReviewOrder.id // Связь треков и исполнителей
Ref TrackArtist: Track.id <> Artist.id // Связь треков и исполнителей
Ref TrackGenre: Track.id <> Genre.id // Связь треков и жанров
Ref UserArtist: User.id <> Artist.id // Связь пользователей и исполнителей