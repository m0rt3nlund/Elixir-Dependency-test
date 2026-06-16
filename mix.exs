defmodule ResolvedDepsError.MixProject do
  use Mix.Project

  def project do
    [
      app: :resolved_deps_error,
      version: "0.1.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:speakers, github: "m0rt3nlund/speakers", tag: "v0.1.1"},
      {:ex_sysinfo, github: "m0rt3nlund/ex_sysinfo"},
      {:heroicons, github: "tailwindlabs/heroicons", tag: "v2.1.1", sparse: "optimized", app: false, compile: false, depth: 1}
    ]
  end
end
