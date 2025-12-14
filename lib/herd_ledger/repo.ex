defmodule HerdLedger.Repo do
  use Ecto.Repo,
    otp_app: :herd_ledger,
    adapter: Ecto.Adapters.Postgres
end
