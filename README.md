# Islands Client State

Defines the client state struct for the _Game of Islands_.

## Struct Fields

An `%Islands.Client.State{}` struct contains the following fields:

* `:game_name` - Name of the game
* `:player_name` - Name of the player
* `:gender` - Gender of the player (`:f` or `:m`)
* `:player_id` - Player identifier (`:player1` or `:player2`)
* `:mode` - Play mode (`:manual` or `:auto`, defaults to `:manual`)
* `:pause` - Pause duration in milliseconds (`0..10_000`, defaults to `0`)
* `:move` - Current move tokens (e.g. `["a", 4, 6]`, `["all"]`, `[4, 6]`, etc.)
* `:tally` - Current `%Islands.Tally{}` struct retrieved from the engine

## Prerequisites

Because `Islands.Client.State.new/5` fetches the initial tally via
`Islands.Engine.tally/2`, the `:islands_engine` application must be running on
node `:islands_engine@<hostname>`.

## Usage

```elixir
alias Islands.Client.State

# Default options (mode: :manual, pause: 0)
state = State.new("battleship", :player1, "Ray", :m)

# With custom options
state = State.new("battleship", :player2, "Ada", :f, mode: :auto, pause: 500)
```

## Installation

If [available in Hex](https://hex.pm), the package can be installed
by adding `islands_client_state` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:islands_client_state, "~> 0.1.28"}
  ]
end
```