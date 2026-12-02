defmodule PrzetargowyPrzeglad.Repo.Migrations.DeleteQueuedFetchTendersNoticesJobs do
  use Ecto.Migration

  # The tender sync moved from hourly to daily. Drop the backlog of hourly jobs
  # that have not started yet so they don't keep running after the deploy.
  def up do
    execute("""
    DELETE FROM oban_jobs
    WHERE worker = 'PrzetargowyPrzeglad.Workers.FetchTendersNotices'
      AND state IN ('available', 'scheduled', 'retryable')
    """)
  end

  def down, do: :ok
end
