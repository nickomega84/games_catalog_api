module Api
  module V1
    class GamesController < ApplicationController
      def index
        @games = Game.includes(:developer).all
        render json: @games, include: { developer: { only: [:name, :country] } }
      end

      def show
        @game = Game.find(params[:id])
        render json: @game, include: :developer
      end
    end
  end
end 