class LeaderboardController < ApplicationController
  def index
    @players = Player.includes(:wins, :losses).all.sort_by { |p| -p.win_count }
  end
end
