class MatchesController < ApplicationController
  def index
    @match = Match.new
    @players = Player.order(:name)
    @recent_matches = Match
      .includes(:winner, :loser) # avoids N+1
      .order(created_at: :desc)
      .limit(50)
  end

  def create
    @match = Match.new(match_params)

    if @match.save
      redirect_to matches_path, notice: "Match recorded"
    else
      @players = Player.order(:name)
      @recent_matches = Match.includes(:winner, :loser).order(created_at: :desc).limit(50)
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    match = Match.find(params[:id])
    match.destroy
    redirect_to matches_path, notice: "Match deleted"
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end