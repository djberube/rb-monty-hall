# frozen_string_literal: true

module MontyHall
  module Models
    # Represents a door in the Monty Hall game.
    class Door
      attr_reader :number, :prize
      attr_accessor :open, :selected

      def initialize(number:, prize:)
        @number = number
        @prize = prize
        @open = false
        @selected = false
      end

      def open?
        @open
      end

      def selected?
        @selected
      end

      def winning?
        @prize.winning?
      end
    end
  end
end
