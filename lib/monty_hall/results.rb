# frozen_string_literal: true

module MontyHall
  # Result of a single game round.
  class GameResult
    attr_reader :won, :switched, :initial_choice, :final_choice, :revealed_doors

    def initialize(game_state)
      @won = game_state.won
      @switched = game_state.switched
      @initial_choice = game_state.guest_initial_choice
      @final_choice = game_state.guest_final_choice
      @revealed_doors = game_state.revealed_doors.dup
    end

    def won?
      @won
    end

    def switched?
      @switched
    end
  end

  # Aggregated results from multiple game rounds.
  class SimulationResults
    attr_reader :results, :scenario_name, :host_name, :guest_name, :scenario_description

    def initialize(scenario_name:, host_name:, guest_name:, scenario_description:)
      @results = []
      @scenario_name = scenario_name
      @host_name = host_name
      @guest_name = guest_name
      @scenario_description = scenario_description
    end

    def add(result)
      @results << result
    end

    def iterations
      results.size
    end

    def wins
      results.count(&:won?)
    end

    def losses
      iterations - wins
    end

    def win_rate
      return 0.0 if iterations.zero?

      wins.to_f / iterations
    end

    def win_percentage
      (win_rate * 100).round(2)
    end

    def loss_percentage
      (100 - win_percentage).round(2)
    end

    def switches
      results.count(&:switched?)
    end

    def switch_rate
      return 0.0 if iterations.zero?

      switches.to_f / iterations
    end

    def to_s
      <<~OUTPUT
        Monty Hall Simulation Results
        =============================
        Scenario: #{scenario_name} (#{scenario_description})
        Host: #{host_name}
        Guest: #{guest_name}
        Iterations: #{iterations}

        Wins: #{wins} (#{win_percentage}%)
        Losses: #{losses} (#{loss_percentage}%)
      OUTPUT
    end
  end
end
