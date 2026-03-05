class Pokeball < ApplicationRecord
  belongs_to :pokemons
  belongs_to :trainers
end
