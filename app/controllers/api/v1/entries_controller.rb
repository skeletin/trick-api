module Api
  module V1
    class EntriesController < ApplicationController
      def index
        entries = Entry.recent.limit(100)
        render json: entries
      end

      def create
        entry = Entry.new(entry_params)

        if entry.save
          render json: entry, status: :created
        else
          render json: { errors: entry.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def entry_params
        params.require(:entry).permit(:name, :instagram_handle, :spoil_level)
      end
    end
  end
end
