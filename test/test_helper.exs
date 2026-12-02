alias PrzetargowyPrzeglad.Stripe.ClientMock

Mox.defmock(ClientMock, for: PrzetargowyPrzeglad.Stripe.ClientBehaviour)

ExUnit.start()
Ecto.Adapters.SQL.Sandbox.mode(PrzetargowyPrzeglad.Repo, :manual)

# Set up global stubs after ExUnit starts
Mox.set_mox_global()
Mox.stub_with(ClientMock, PrzetargowyPrzeglad.Stripe.ClientStub)
