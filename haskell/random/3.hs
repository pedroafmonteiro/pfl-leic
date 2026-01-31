type Title = String

type Artist = String

type Duration = Int -- seconds

type Song = (Title, Artist, Duration)

type Playlist = [Song]

myPlaylist :: Playlist
myPlaylist =
  [ ("Bohemian Rhapsody", "Queen", 354),
    ("Blitzkrieg Bop", "Ramones", 134),
    ("Yesterday", "Beatles", 125),
    ("Radio Ga Ga", "Queen", 343)
  ]

getShortSongs :: Playlist -> Artist -> [Title]
getShortSongs list artist = [title | (title, artist1, duration) <- list, duration < 180, artist == artist1]

totalDuration :: Playlist -> Int
totalDuration [] = 0
totalDuration ((_, _, duration) : rest) =
  duration + totalDuration rest

longSongArtists :: Playlist -> [Artist]
longSongArtists list = map (\(_, artist, _) -> artist) (filter (\(_, _, duration) -> duration > 300) list)

removeArtist :: Playlist -> Artist -> Playlist
removeArtist [] _ = []
removeArtist ((title, artist, dur) : rest) target
  | artist == target = removeArtist rest target
  | otherwise = (title, artist, dur) : removeArtist rest target