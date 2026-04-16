# frozen_string_literal: true

module MontyHall
  module Models
    # Tracks the state of a single game round.
    class GameState
      attr_accessor :doors, :guest_initial_choice, :revealed_doors,
                    :guest_final_choice, :switched, :won

      def initialize
        @doors = []
        @guest_initial_choice = nil
        @revealed_doors = []
        @guest_final_choice = nil
        @switched = false
        @won = false
      end

      def selected_door
        doors.find(&:selected?)
      end

      def available_doors
        doors.reject { |d| d.open? || d.selected? }
      end

      def closed_doors
        doors.reject(&:open?)
      end
    end
  end
end
