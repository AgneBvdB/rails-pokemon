class PokeballsController < ApplicationController
  def create
    @pokemon = Pokemon.find(params[:pokemon_id])
    @pokeball = Pokeball.new(pokeball_params)
    @pokeball.pokemon = @pokemon
    if @pokeball.save
      redirect_to trainer_path(@pokeball[:trainer_id])
    else
      render "pokemons/show", status: :unprocessable_entity
    end
  end

  def destroy
    @pokeball = Pokeball.find(params[:id])
    @pokeball.destroy

    redirect_to trainer_path(@pokeball.trainer), status: :see_other
  end

  private

  def pokeball_params
    params.require(:pokeball).permit(:trainer_id, :caught_on, :location)
  end
end
