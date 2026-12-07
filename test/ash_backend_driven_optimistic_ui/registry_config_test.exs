defmodule AshBackendDrivenOptimisticUi.RegistryConfigTest do
  use ExUnit.Case, async: false

  alias AshBackendDrivenOptimisticUi.Registry
  alias AshBackendDrivenOptimisticUi.TestSupport.CycleDomain

  @host_app :optimistic_ui_host_app

  setup do
    previous_otp_app = Application.fetch_env!(:ash_backend_driven_optimistic_ui, :otp_app)
    Application.put_env(:ash_backend_driven_optimistic_ui, :otp_app, @host_app)
    Application.put_env(@host_app, :ash_domains, [CycleDomain])
    :persistent_term.erase({Registry, :rules})

    on_exit(fn ->
      Application.put_env(:ash_backend_driven_optimistic_ui, :otp_app, previous_otp_app)
      Application.delete_env(@host_app, :ash_domains)
      :persistent_term.erase({Registry, :rules})
    end)
  end

  describe "GIVEN no :otp_app configured WHEN the snapshots are checked or rewritten" do
    @describetag :tmp_dir

    setup do
      Application.delete_env(:ash_backend_driven_optimistic_ui, :otp_app)
      :ok
    end

    test "THEN assert_snapshots_current fails naming the missing config", %{tmp_dir: dir} do
      error =
        assert_raise ArgumentError, fn ->
          AshBackendDrivenOptimisticUi.Test.assert_snapshots_current(snapshot_dir: dir)
        end

      assert error.message =~ "config :ash_backend_driven_optimistic_ui, otp_app: :my_app"
    end

    test "THEN the snapshot task fails naming the missing config and writes nothing", %{tmp_dir: dir} do
      error = assert_raise Mix.Error, fn -> Mix.Tasks.OptimisticUi.Snapshot.run(["--update", "--dir", dir]) end

      assert error.message =~ "config :ash_backend_driven_optimistic_ui, otp_app: :my_app"
      assert File.ls!(dir) == []
    end

    test "THEN the app's :ash_domains missing is named too", %{tmp_dir: dir} do
      Application.put_env(:ash_backend_driven_optimistic_ui, :otp_app, :optimistic_ui_empty_app)

      error =
        assert_raise ArgumentError, fn ->
          AshBackendDrivenOptimisticUi.Test.assert_snapshots_current(snapshot_dir: dir)
        end

      assert error.message =~ "config :optimistic_ui_empty_app, ash_domains: [MyApp.Domain]"
    end

    test "THEN reading the rules at runtime still gives no rules" do
      :persistent_term.erase({Registry, :rules})

      assert Registry.rules()["rules"] == %{}
      :persistent_term.erase({Registry, :rules})
    end
  end

  describe "GIVEN a host app configured through :otp_app" do
    test "WHEN rules/0 is read THEN it builds from that app's :ash_domains" do
      assert Registry.rules() == Registry.rules([CycleDomain])
    end
  end
end
