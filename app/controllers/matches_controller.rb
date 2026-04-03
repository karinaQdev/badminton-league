class MatchesController < ApplicationController
  def new
    @tournament = Tournament.find(params[:tournament_id])
    @match = @tournament.matches.new
    @players = Player.all
  end

  def create
    @tournament = Tournament.find(params[:tournament_id])
    @match = @tournament.matches.new(match_params)

    if @match.save
      redirect_to @tournament, notice: "Match added"
    else
      @players = Player.all
      render :new
    end
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
