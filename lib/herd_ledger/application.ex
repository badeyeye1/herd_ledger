defmodule HerdLedger.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      HerdLedgerWeb.Telemetry,
      HerdLedger.Repo,
      {DNSCluster, query: Application.get_env(:herd_ledger, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: HerdLedger.PubSub},
      # Start a worker by calling: HerdLedger.Worker.start_link(arg)
      # {HerdLedger.Worker, arg},
      # Start to serve requests, typically the last entry
      HerdLedgerWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HerdLedger.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    HerdLedgerWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
