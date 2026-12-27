# ┌─────────────────────────────────────────────────────────────────┐
# │ Inspired by the course "Elixir for Programmers" by Dave Thomas. │
# └─────────────────────────────────────────────────────────────────┘
defmodule Islands.Client.State do
  @moduledoc """
  Defines the client state struct for the _Game of Islands_.

  The client state struct contains the fields:

    - `game_name`
    - `player_name`
    - `gender`
    - `player_id`
    - `mode`
    - `pause`
    - `move`
    - `tally`

  representing the properties of a client state in the _Game of Islands_.

  ##### Inspired by the course [Elixir for Programmers](https://codestool.coding-gnome.com/courses/elixir-for-programmers) by Dave Thomas.
  """

  alias __MODULE__
  alias Islands.Client.IslandType
  alias Islands.{Engine, Game, Player, PlayerID, Tally}

  @default_options %{mode: :manual, pause: 0}
  @genders [:f, :m]
  @modes [:manual, :auto]
  @pause_range 0..10_000
  @player_ids [:player1, :player2]
  @fields [
    :game_name,
    :player_name,
    :gender,
    :player_id,
    :mode,
    :pause,
    :move,
    :tally
  ]

  @enforce_keys @fields
  defstruct @fields

  @typedoc "A client state struct for the Game of Islands"
  @type t :: %State{
          game_name: Game.name(),
          player_name: Player.name(),
          gender: Player.gender(),
          player_id: PlayerID.t(),
          mode: :manual | :auto,
          pause: 0..10_000,
          # Like ["a", 4, 6], ["all"], [4, 6], ["set"] or ["stop"]
          move: [IslandType.code() | non_neg_integer | String.t()],
          tally: Tally.t()
        }
  @doc """
  Builds a new client state struct for the _Game of Islands_.
  """
  @spec new(
          Game.name(),
          PlayerID.t(),
          Player.name(),
          Player.gender(),
          keyword
        ) :: t | {:error, :invalid_client_state_args}
  def new(game_name, player_id, player_name, gender, options \\ [])

  def new(game_name, player_id, player_name, gender, options)
      when is_binary(game_name) and is_binary(player_name) and
             player_id in @player_ids and gender in @genders and
             is_list(options) do
    %{mode: mode, pause: pause} = parse(options)

    %State{
      game_name: game_name,
      player_name: player_name,
      gender: gender,
      player_id: player_id,
      mode: mode,
      pause: pause,
      # Like ["a", 4, 6], ["all"], [4, 6], ["set"] or ["stop"]
      move: [],
      tally: Engine.tally(game_name, player_id)
    }
  end

  def new(_game_name, _player_id, _player_name, _gender, _options),
    do: {:error, :invalid_client_state_args}

  ## Private functions

  # parse(mode: :auto) -> %{pause: 0, mode: :auto}
  # parse(pause: 10) -> %{pause: 10, mode: :manual}
  # parse(pause: 10, what: :who, mode: :autox) -> %{pause: 10, mode: :manual}
  # parse(pause: 10, what: :who, mode: :auto) -> %{pause: 10, mode: :auto}
  # Invalid values for mode and pause are silently replaced with defaults.
  @spec parse(keyword) :: map
  defp parse(options), do: parse(options, @default_options)

  @spec parse(keyword, map) :: map
  defp parse([], options), do: options

  defp parse([{:mode, mode} | rest], options) when mode in @modes,
    do: parse(rest, %{options | mode: mode})

  defp parse([{:pause, pause} | rest], options) when pause in @pause_range,
    do: parse(rest, %{options | pause: pause})

  defp parse([_bad_option | rest], options), do: parse(rest, options)
end
