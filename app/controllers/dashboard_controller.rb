class DashboardController < ApplicationController
  def index
    @players_count = Player.count
    @tournaments_count = Tournament.count
    @matches_count = Match.count
    @recent_tournaments = Tournament.includes(matches: [ :winner, :loser ]).last(4).reverse
  end
end
