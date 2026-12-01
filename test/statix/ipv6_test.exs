defmodule Statix.IPv6Test do
  use Statix.TestCase, port: 8126, family: :inet6

  use Statix, runtime_config: true

  test "sends to an IPv6 address" do
    connect(host: "::1", port: 8126)

    increment("sample", 2, tags: ["foo:bar"])
    assert_receive {:test_server, %{host: {0, 0, 0, 0, 0, 0, 0, 1}}, "sample:2|c|#foo:bar"}
  end

  test "keeps IPv4 for a host that resolves to both families" do
    assert %Statix.Conn{address: {127, 0, 0, 1}} = Statix.Conn.new("localhost", 8126, "")
  end

  test "raises for a host that resolves to neither family" do
    assert_raise RuntimeError, ~r/cannot get the IP address/, fn ->
      Statix.Conn.new("no-such-host.invalid", 8126, "")
    end
  end
end
