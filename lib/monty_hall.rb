# frozen_string_literal: true

# Monty Hall problem simulator library.
module MontyHall
  # Game model classes.
  module Models; end

  # Plugin system for extensibility.
  module Plugins
    # Game scenario plugins.
    module Scenarios; end
    # Host behavior plugins.
    module Hosts; end
    # Guest strategy plugins.
    module Guests; end
  end

  # Plugin registries.
  module Registry; end
end

# Models
require_relative 'monty_hall/models/prize'
require_relative 'monty_hall/models/car'
require_relative 'monty_hall/models/goat'
require_relative 'monty_hall/models/door'
require_relative 'monty_hall/models/game_state'

# Registry
require_relative 'monty_hall/registry/base'
require_relative 'monty_hall/registry/scenario_registry'
require_relative 'monty_hall/registry/host_registry'
require_relative 'monty_hall/registry/guest_registry'

# Plugin base classes
require_relative 'monty_hall/plugins/scenarios/base'
require_relative 'monty_hall/plugins/hosts/base'
require_relative 'monty_hall/plugins/guests/base'

# Built-in scenarios
require_relative 'monty_hall/plugins/scenarios/classic'
require_relative 'monty_hall/plugins/scenarios/n_doors'
require_relative 'monty_hall/plugins/scenarios/multi_car'

# Built-in hosts
require_relative 'monty_hall/plugins/hosts/classic'
require_relative 'monty_hall/plugins/hosts/random'
require_relative 'monty_hall/plugins/hosts/malicious'

# Built-in guests
require_relative 'monty_hall/plugins/guests/always_switch'
require_relative 'monty_hall/plugins/guests/never_switch'
require_relative 'monty_hall/plugins/guests/random'
require_relative 'monty_hall/plugins/guests/switch_on_goat'
require_relative 'monty_hall/plugins/guests/switch_on_car'

# Core
require_relative 'monty_hall/results'
require_relative 'monty_hall/simulator'
