import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../models/cast_model.dart';

class MockDownloadedItem {
  final int id;
  final String title;
  final String posterPath;
  final String fileSize;
  final String quality;
  final double progress; 
  final String downloadDate;

  const MockDownloadedItem({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.fileSize,
    required this.quality,
    required this.progress,
    required this.downloadDate,
  });
}

class MockUserProfile {
  final String name;
  final String email;
  final String avatarUrl;
  final String membershipPlan;
  final String renewalDate;

  const MockUserProfile({
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.membershipPlan,
    required this.renewalDate,
  });
}

class MockLocalDataSource {
  List<MovieModel> getMockTrendingMovies() {
    return [
      const MovieModel(
        id: 693134,
        title: 'Dune: Part Two',
        overview: 'Follow the mythic journey of Paul Atreides as he unites with Chani and the Fremen while on a warpath of revenge against the conspirators who destroyed his family.',
        posterPath: '/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
        backdropPath: '/xOMo8BRK7PfcJv9JCnx7s520bIw.jpg',
        voteAverage: 8.3,
        voteCount: 4892,
        releaseDate: '2024-02-27',
        genreIds: [878, 12],
        popularity: 1540.2,
      ),
      const MovieModel(
        id: 823464,
        title: 'Godzilla x Kong: The New Empire',
        overview: 'Following their explosive showdown, Godzilla and Kong must reunite against a colossal undiscovered threat hidden within our world.',
        posterPath: '/tMefBSflR6PGQLv7WvFPpKLZkyk.jpg',
        backdropPath: '/qrGtVF3YZvjvNzVe3bhbt82mJHF.jpg',
        voteAverage: 7.2,
        voteCount: 3100,
        releaseDate: '2024-03-27',
        genreIds: [28, 878, 12],
        popularity: 1210.5,
      ),
      const MovieModel(
        id: 1022789,
        title: 'Inside Out 2',
        overview: 'Teenager Riley experiences brand new emotions as Joy, Sadness, Anger, Fear and Disgust make room for Anxiety and Envy.',
        posterPath: '/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
        backdropPath: '/xg27NrXi7VXCGUr7MG75UqLl6Vg.jpg',
        voteAverage: 7.7,
        voteCount: 3820,
        releaseDate: '2024-06-11',
        genreIds: [16, 10751, 12, 35],
        popularity: 1890.3,
      ),
      const MovieModel(
        id: 533535,
        title: 'Deadpool & Wolverine',
        overview: 'A listless Wade Wilson toils in civilian life until the Time Variance Authority pulls him into a mission that will reshape the multiverse alongside Wolverine.',
        posterPath: '/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
        backdropPath: '/yDHYTfA3R0jFYba16jBB1jv82ea.jpg',
        voteAverage: 7.9,
        voteCount: 3200,
        releaseDate: '2024-07-24',
        genreIds: [28, 35, 878],
        popularity: 2150.0,
      ),
      const MovieModel(
        id: 653346,
        title: 'Kingdom of the Planet of the Apes',
        overview: 'Several generations in the future following Caesar\'s reign, apes are now the dominant species living harmoniously, and humans have been reduced to living in the shadows.',
        posterPath: '/gKkl37BQuKTanygYQG1pyYgLVgf.jpg',
        backdropPath: '/fqv8v6AycXKsivp1T5oKtLbGXce.jpg',
        voteAverage: 7.1,
        voteCount: 2450,
        releaseDate: '2024-05-08',
        genreIds: [878, 12, 28],
        popularity: 980.2,
      ),
    ];
  }

  List<MovieModel> getMockPopularMovies() {
    return [
      const MovieModel(
        id: 573435,
        title: 'Bad Boys: Ride or Die',
        overview: 'After their late former Captain is framed, Lowrey and Burnett try to clear his name, only to end up on the run themselves.',
        posterPath: '/nP6RliHjxsz4irTKsxe8FRhKZYl.jpg',
        backdropPath: '/ga4OLm4qLxO1ymUpjnpzpDfCDA7.jpg',
        voteAverage: 7.6,
        voteCount: 1840,
        releaseDate: '2024-06-05',
        genreIds: [28, 80, 35],
        popularity: 940.1,
      ),
      const MovieModel(
        id: 746036,
        title: 'The Fall Guy',
        overview: 'A down-and-out stuntman must find the missing star of his ex-girlfriend\'s blockbuster film.',
        posterPath: '/aBkqu79JH9acNsIkJeNkLclTQ2h.jpg',
        backdropPath: '/H5HjE4Xb9N94Zp270Bf6uN0d46P.jpg',
        voteAverage: 7.3,
        voteCount: 1720,
        releaseDate: '2024-04-24',
        genreIds: [28, 35, 18],
        popularity: 820.0,
      ),
      const MovieModel(
        id: 945961,
        title: 'Alien: Romulus',
        overview: 'While scavenging the deep ends of a derelict space station, a group of young space colonizers come face to face with the most terrifying life form in the universe.',
        posterPath: '/b33nnKl1GSFbao4l3fZDDqsMx0F.jpg',
        backdropPath: '/9SSEUrSqhljBMzRe4aBTh17r01x.jpg',
        voteAverage: 7.4,
        voteCount: 1980,
        releaseDate: '2024-08-13',
        genreIds: [27, 878],
        popularity: 1420.0,
      ),
      const MovieModel(
        id: 519182,
        title: 'Despicable Me 4',
        overview: 'Gru and Lucy and their girls welcome a new member to the Gru family, Gru Jr., who is intent on tormenting his dad.',
        posterPath: '/wWba3TaojhK7NjnLxV02dwbtSSP.jpg',
        backdropPath: '/lgkGysTk1fmmZui4mK0Y9qDYvBp.jpg',
        voteAverage: 7.2,
        voteCount: 1650,
        releaseDate: '2024-06-20',
        genreIds: [16, 10751, 35, 28],
        popularity: 1100.0,
      ),
    ];
  }

  List<MovieModel> getMockNowPlayingMovies() {
    return [
      const MovieModel(
        id: 917496,
        title: 'Beetlejuice Beetlejuice',
        overview: 'After a family tragedy, three generations of the Deetz family return home to Winter River. Still haunted by Beetlejuice, Lydia\'s life is turned upside down.',
        posterPath: '/kKgQzkUCUm0Bq1i6fQ31yB8kG8v.jpg',
        backdropPath: '/18TSJF1WLA4CkymvVU6KXCV1507.jpg',
        voteAverage: 7.1,
        voteCount: 1200,
        releaseDate: '2024-09-04',
        genreIds: [35, 14, 27],
        popularity: 1350.0,
      ),
      const MovieModel(
        id: 1034541,
        title: 'Terrifier 3',
        overview: 'Art the Clown is set to unleash chaos on the unsuspecting residents of Miles County as they peacefully drift off to sleep on Christmas Eve.',
        posterPath: '/l1175hgL5vgO92Xf1dFAWWx9BK8.jpg',
        backdropPath: '/18TSJF1WLA4CkymvVU6KXCV1507.jpg',
        voteAverage: 7.3,
        voteCount: 950,
        releaseDate: '2024-10-09',
        genreIds: [27, 53],
        popularity: 1680.0,
      ),
      const MovieModel(
        id: 889737,
        title: 'Joker: Folie à Deux',
        overview: 'While struggling with his dual identity, Arthur Fleck not only stumbles upon true love, but also finds the musical rhythm that\'s always been inside him.',
        posterPath: '/aciP8Km0waTLXEY0LHPRik2xPTY.jpg',
        backdropPath: '/uGmYq0iqOPi9jFcXYUWz6Q72o3P.jpg',
        voteAverage: 6.0,
        voteCount: 1400,
        releaseDate: '2024-10-01',
        genreIds: [18, 80, 53],
        popularity: 1200.0,
      ),
    ];
  }

  List<MovieModel> getMockTopRatedMovies() {
    return [
      const MovieModel(
        id: 278,
        title: 'The Shawshank Redemption',
        overview: 'Imprisoned in the 1940s for the double murder of his wife and her lover, upstanding banker Andy Dufresne begins a new life at the Shawshank prison.',
        posterPath: '/9cqNxx0GxF0bflZmeSMuL5tnGzr.jpg',
        backdropPath: '/kXfqcdQKsToO0OUXHcrrNCHDBzO.jpg',
        voteAverage: 8.7,
        voteCount: 26000,
        releaseDate: '1994-09-23',
        genreIds: [18, 80],
        popularity: 140.0,
      ),
      const MovieModel(
        id: 238,
        title: 'The Godfather',
        overview: 'Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family.',
        posterPath: '/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
        backdropPath: '/tmU7GeKVybMWF92GImsGqa5iO3G.jpg',
        voteAverage: 8.7,
        voteCount: 19800,
        releaseDate: '1972-03-14',
        genreIds: [18, 80],
        popularity: 130.0,
      ),
      const MovieModel(
        id: 155,
        title: 'The Dark Knight',
        overview: 'Batman raises the stakes in his war on crime with the help of Lt. Jim Gordon and District Attorney Harvey Dent.',
        posterPath: '/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
        backdropPath: '/dqK9Hag1054tghRQSqLSfrkvQnA.jpg',
        voteAverage: 8.5,
        voteCount: 31800,
        releaseDate: '2008-07-16',
        genreIds: [18, 28, 80, 53],
        popularity: 125.0,
      ),
      const MovieModel(
        id: 129,
        title: 'Spirited Away',
        overview: 'A young girl, Chihiro, becomes trapped in a strange new world of spirits. When her parents undergo a mysterious transformation, she must call upon the courage within herself.',
        posterPath: '/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg',
        backdropPath: '/Ab8mkHmkYADjU7wQiOkia9BzGvS.jpg',
        voteAverage: 8.5,
        voteCount: 15900,
        releaseDate: '2001-07-20',
        genreIds: [16, 10751, 14],
        popularity: 115.0,
      ),
    ];
  }

  List<MovieModel> getMockUpcomingMovies() {
    return [
      const MovieModel(
        id: 933260,
        title: 'The Substance',
        overview: 'A fading celebrity decides to use a black market drug, a cell-replicating substance that temporarily creates a younger, better version of herself.',
        posterPath: '/lQfdEgTIs84jRrg9Z4kHHb0t1vA.jpg',
        backdropPath: '/7h6TqPB3ES54yd9tl4fR2F9R3aT.jpg',
        voteAverage: 7.4,
        voteCount: 1250,
        releaseDate: '2024-11-08',
        genreIds: [27, 878, 18],
        popularity: 1280.0,
      ),
      const MovieModel(
        id: 402431,
        title: 'Wicked: Part I',
        overview: 'Elphaba, an ostracized green-skinned girl from Munchkinland, and Glinda, an ambitious, popular young woman, become unlikely friends in the Land of Oz.',
        posterPath: '/xDGbZ0JJ3mYaGKy4NzdAq8GQI2M.jpg',
        backdropPath: '/uLqNG1LgXmY1VqL69W5rR19L0a9.jpg',
        voteAverage: 7.6,
        voteCount: 890,
        releaseDate: '2024-11-22',
        genreIds: [14, 10402, 10751],
        popularity: 1450.0,
      ),
      const MovieModel(
        id: 558449,
        title: 'Gladiator II',
        overview: 'Years after witnessing the death of the revered hero Maximus at the hands of his uncle, Lucius must enter the Colosseum after his home is conquered.',
        posterPath: '/2cxhvwyEwRlysAmRH4iodkvo0z5.jpg',
        backdropPath: '/7h6TqPB3ES54yd9tl4fR2F9R3aT.jpg',
        voteAverage: 7.8,
        voteCount: 1670,
        releaseDate: '2024-11-15',
        genreIds: [28, 12, 18],
        popularity: 2300.0,
      ),
      const MovieModel(
        id: 1241982,
        title: 'Moana 2',
        overview: 'After receiving an unexpected call from her wayfinding ancestors, Moana journeys to the far seas of Oceania and into dangerous, long-lost waters.',
        posterPath: '/4YZpsylJTsvAip20hoAiuB1tu7u.jpg',
        backdropPath: '/tElnmtQ6yz1PjN1kePNl8yMSb59.jpg',
        voteAverage: 7.5,
        voteCount: 920,
        releaseDate: '2024-11-27',
        genreIds: [16, 10751, 12, 10402],
        popularity: 1890.0,
      ),
    ];
  }

  List<MovieModel> searchMockMovies(String query) {
    final lower = query.toLowerCase();
    final all = [
      ...getMockTrendingMovies(),
      ...getMockPopularMovies(),
      ...getMockNowPlayingMovies(),
      ...getMockUpcomingMovies(),
      ...getMockTopRatedMovies(),
    ];

    return all.where((m) => m.title.toLowerCase().contains(lower) || (m.overview?.toLowerCase().contains(lower) ?? false)).toList();
  }

  MovieDetailModel getMockMovieDetails(int movieId) {
    return MovieDetailModel(
      id: movieId,
      title: 'Dune: Part Two',
      overview: 'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the universe, he endeavors to prevent a terrible future only he can foresee.',
      posterPath: '/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
      backdropPath: '/xOMo8BRK7PfcJv9JCnx7s520bIw.jpg',
      voteAverage: 8.3,
      voteCount: 4892,
      releaseDate: '2024-02-27',
      runtime: 166,
      genres: const ['Science Fiction', 'Adventure', 'Action'],
      tagline: 'Long live the fighters.',
      status: 'Released',
    );
  }

  List<CastModel> getMockCast(int movieId) {
    return const [
      CastModel(id: 1, name: 'Timothée Chalamet', character: 'Paul Atreides', profilePath: '/BE2sdjpgsa2rNTFa66f7P2p0.jpg'),
      CastModel(id: 2, name: 'Zendaya', character: 'Chani', profilePath: '/r3A7evQLik8X9w0a6u6b11wA9c.jpg'),
      CastModel(id: 3, name: 'Rebecca Ferguson', character: 'Lady Jessica', profilePath: '/4ZpGha5r9qZ9l5K6v1.jpg'),
      CastModel(id: 4, name: 'Javier Bardem', character: 'Stilgar', profilePath: '/6r4d12345.jpg'),
      CastModel(id: 5, name: 'Austin Butler', character: 'Feyd-Rautha Harkonnen', profilePath: '/7u56a123.jpg'),
      CastModel(id: 6, name: 'Florence Pugh', character: 'Princess Irulan', profilePath: '/8v67b456.jpg'),
    ];
  }

  List<MockDownloadedItem> getMockDownloads() {
    return const [
      MockDownloadedItem(
        id: 693134,
        title: 'Dune: Part Two',
        posterPath: '/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
        fileSize: '2.4 GB',
        quality: '4K Ultra HD',
        progress: 1.0,
        downloadDate: 'Sep 10, 2024',
      ),
      MockDownloadedItem(
        id: 533535,
        title: 'Deadpool & Wolverine',
        posterPath: '/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
        fileSize: '1.8 GB',
        quality: '1080p FHD',
        progress: 1.0,
        downloadDate: 'Sep 8, 2024',
      ),
      MockDownloadedItem(
        id: 1022789,
        title: 'Inside Out 2',
        posterPath: '/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
        fileSize: '1.2 GB',
        quality: '1080p FHD',
        progress: 0.72,
        downloadDate: 'Downloading...',
      ),
    ];
  }

  MockUserProfile getUserProfile() {
    return const MockUserProfile(
      name: 'Alexander Hunt',
      email: 'alex.hunt@courtclick.com',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300',
      membershipPlan: 'Premium 4K Ultra HD',
      renewalDate: 'November 24, 2026',
    );
  }
}
