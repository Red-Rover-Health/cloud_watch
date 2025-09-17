defmodule CloudWatch.Mixfile do
  use Mix.Project

  @version "0.4.2"

  def project do
    [
      app: :cloud_watch,
      version: @version,
      elixir: "~> 1.14",
      build_embedded: Mix.env() == :prod,
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      elixirc_paths: elixirc_paths(Mix.env()),
      description: "Amazon CloudWatch-logger backend for Elixir",
      package: package(),
      lockfile: lockfile()
    ]
  end

  # Configuration for the OTP application
  #
  # Type "mix help compile.app" for more information
  def application do
    cond do
      Code.ensure_loaded?(AWS) ->
        [extra_applications: [:logger, :aws]]

      Code.ensure_loaded?(ExAws) ->
        [extra_applications: [:logger, :ex_aws]]

      true ->
        [extra_applications: [:logger]]
    end
  end

  # This makes sure your factory and any other modules in test/support are compiled
  # when in the test environment.
  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]


  defp deps do
    [
      # Static code analysis
      {:credo, ">= 0.0.0", only: [:dev, :test], runtime: false},

      {:aws, "~> 1.0.9", optional: true},
      # Include mime for ex_aws; mime 2.x requires Elixir ~> 1.10
      {:mime, "~> 2.0", optional: true},
      {:ex_aws, "~> 2.2", optional: true},
      {:httpoison, ">= 2.2.3"},
      {:telemetry, "~> 1.3.0"},

      {:mock, "~> 0.3.5", only: :test},
      {:ex_doc, "~> 0.38.4", only: :dev, runtime: false}
    ]
  end

  defp lockfile do
    cond do
      Version.match?(System.version(), "< 1.10.0") ->
        "mix_legacy.lock"
      true ->
        "mix.lock"
    end
  end

  defp package do
    [
      name: :cloud_watch,
      maintainers: ["Josh Kuiros", "Peter Menhart"],
      licenses: ["MIT"],
      links: %{"GitHub" => "https://github.com/heyoutline/cloud_watch"}
    ]
  end
end
