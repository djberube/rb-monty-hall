# frozen_string_literal: true

module MontyHall
  # Runs Monty Hall game simulations.
  class Simulator
    attr_reader :scenario, :host, :guest, :scenario_name, :host_name, :guest_name

    def initialize(scenario:, host:, guest:, **names)
      @scenario = scenario
      @host = host
      @guest = guest
      @scenario_name = names[:scenario_name] || derive_name(scenario)
      @host_name = names[:host_name] || derive_name(host)
      @guest_name = names[:guest_name] || derive_name(guest)
    end

    def run_single
      game_state = setup_game
      make_initial_choice(game_state)
      reveal_doors(game_state)
      handle_switch_decision(game_state)
      game_state.won = game_state.doors[game_state.guest_final_choice].winning?
      GameResult.new(game_state)
    end

    def run(iterations:)
      results = SimulationResults.new(
        scenario_name: scenario_name,
        host_name: host_name,
        guest_name: guest_name,
        scenario_description: scenario.description
      )

      iterations.times { results.add(run_single) }
      results
    end

    private

    def derive_name(obj)
      obj.class.name.split('::').last.downcase
    end

    def setup_game
      game_state = Models::GameState.new
      game_state.doors = scenario.setup
      game_state
    end

    def make_initial_choice(game_state)
      initial_choice = guest.make_initial_choice(game_state)
      game_state.guest_initial_choice = initial_choice
      game_state.doors[initial_choice].selected = true
    end

    def reveal_doors(game_state)
      revealed = host.reveal_doors(game_state)
      game_state.revealed_doors = revealed
      revealed.each { |door_num| game_state.doors[door_num].open = true }
    end

    def handle_switch_decision(game_state)
      game_state.switched = guest.decide_switch?(game_state)
      game_state.guest_final_choice = if game_state.switched
                                        switch_door(game_state)
                                      else
                                        game_state.guest_initial_choice
                                      end
    end

    def switch_door(game_state)
      available = game_state.available_doors
      return game_state.guest_initial_choice if available.empty?

      game_state.doors[game_state.guest_initial_choice].selected = false
      new_choice = available.sample
      new_choice.selected = true
      new_choice.number
    end
  end
end
