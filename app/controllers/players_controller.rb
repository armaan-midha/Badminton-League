class PlayersController < ApplicationController
  def index
    @player = Player.new
    @players = Player.order(created_at: :desc)
    @force_delete_player_id = params[:force_delete_player_id]
  end

  def create
    @player = Player.new(player_params)

    if @player.save
      redirect_to players_path, notice: "Player added"
    else
      @players = Player.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  # Step 1: strict delete attempt
  def destroy
    player = Player.find(params[:id])

    if player.matches_exist?
      redirect_to players_path(
        force_delete_player_id: player.id
      ), alert: "#{player.name} has matches. Deleting will remove match history. Click 'Force delete' to proceed."
      return
    end

    player.destroy
    redirect_to players_path, notice: "Player removed"
  end

  # Step 2: force delete confirmation action
  def force_destroy
    player = Player.find(params[:id])

    ActiveRecord::Base.transaction do
      # delete all matches involving this player
      Match.where(winner_id: player.id).or(Match.where(loser_id: player.id)).find_each(&:destroy!)
      # counters will be decremented by Match callbacks
      player.destroy!
    end

    redirect_to players_path, notice: "Player and all related matches deleted"
  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotDestroyed => e
    redirect_to players_path, alert: e.message
  end

  private

  def player_params
    params.require(:player).permit(:name)
  end
end