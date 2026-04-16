# frozen_string_literal: true

require_relative 'prize'

module MontyHall
  module Models
    # A winning prize (the car).
    class Car < Prize
      def initialize
        super(name: 'Car')
      end

      def winning?
        true
      end
    end
  end
end
