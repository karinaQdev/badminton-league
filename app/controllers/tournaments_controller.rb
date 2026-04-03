class TournamentsController < ApplicationController
  def index
    @tournaments = Tournament.includes(matches: [ :winner, :loser ]).all
  end

  def show
    @tournament = Tournament.find(params[:id])
    @matches = @tournament.matches.includes(:winner, :loser)
  end

  def new
    @tournament = Tournament.new
  end

  def create
    @tournament = Tournament.new(tournament_params)

    if @tournament.save
      redirect_to @tournament, notice: "Tournament created"
    else
      render :new
    end
  end

  def destroy
    @tournament = Tournament.find(params[:id])
    @tournament.destroy
    redirect_to tournaments_path, notice: "Tournament deleted"
  end

  private

  def tournament_params
    params.require(:tournament).permit(:name)
  end
end
