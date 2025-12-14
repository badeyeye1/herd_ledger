defmodule HerdLedgerWeb.PageController do
  use HerdLedgerWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
