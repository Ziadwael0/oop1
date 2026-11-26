void main(){
  movie casinoRoyale = movie('Casino Royale', 'Eon Productions', 'PG13');
  movie toyStory = movie.noRating('Toy Story', 'Pixar');
  movie inception = movie('Inception', 'Warner Bros.', 'PG13');
  movie matrix = movie('The Matrix', 'Warner Bros.', 'R');
  List<movie> allMovies=[casinoRoyale,toyStory,inception,matrix];

  List<movie> filteredMovies = movie.getPG(allMovies);
  print('Movies with "PG" in rating:');
  for (movie m in filteredMovies) {
    print(m.title);
  }
}

class movie{
  String title;
  String studio;
  String rating;
  movie(this.title,this.studio,this.rating);
  movie.noRating(this.title,this.studio):rating="PG";
  static List<movie> getPG(List<movie> movies){
    List<movie> pgMovies = [];
      for(movie m in movies){
        if(m.rating.contains("PG")){
          pgMovies.add(m);
        }
      }
      return pgMovies;
    }
  }

