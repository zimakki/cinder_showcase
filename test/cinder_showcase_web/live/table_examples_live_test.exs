defmodule CinderShowcaseWeb.TableExamplesLiveTest do
  use CinderShowcaseWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  alias CinderShowcase.Showcase.{Department, User}

  describe "Table Examples Index LiveView" do
    test "displays table examples overview", %{conn: conn} do
      {:ok, _view, html} = live(conn, ~p"/tables")

      assert html =~ "Table Examples"
      assert html =~ "Users Table"
      assert html =~ "Departments Table"
    end
  end

  describe "Users Table LiveView" do
    setup do
      john =
        User
        |> Ash.Changeset.for_create(:create, %{
          name: "John Doe",
          email: "john@example.com",
          status: :active,
          profile: %{"location" => "Berlin", "experience_years" => 5, "skills" => ["Elixir"]}
        })
        |> Ash.create!()

      jane =
        User
        |> Ash.Changeset.for_create(:create, %{
          name: "Jane Smith",
          email: "jane@example.com",
          status: :active,
          profile: %{"location" => "Paris", "experience_years" => 7, "skills" => ["Phoenix"]}
        })
        |> Ash.create!()

      {:ok, john: john, jane: jane}
    end

    test "displays users table with Cinder component", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/tables/users")
      html = render_async(view)

      assert html =~ "Users Table"
      assert html =~ "<table"
      assert html =~ "Name"
      assert html =~ "Email"
    end

    test "allows filtering users by name", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/tables/users")
      _ = render_async(view)

      view
      |> form("form[phx-change=filter_change]")
      |> render_change(%{"filters" => %{"name" => "John"}})

      html = render_async(view)
      assert html =~ "1 active"
    end

    test "allows sorting users by email", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/tables/users")
      _ = render_async(view)

      view
      |> element("[phx-click=toggle_sort][phx-value-key=email]")
      |> render_click()

      html = render_async(view)
      assert html =~ "<table"
    end
  end

  describe "Departments Table LiveView" do
    setup do
      department =
        Department
        |> Ash.Changeset.for_create(:create, %{
          name: "Engineering",
          description: "Core product engineering",
          budget: Decimal.new("1500000"),
          head_count: 42
        })
        |> Ash.create!()

      {:ok, department: department}
    end

    test "displays departments table with Cinder component", %{conn: conn} do
      {:ok, view, _html} = live(conn, ~p"/tables/departments")
      html = render_async(view)

      assert html =~ "Departments Table"
      assert html =~ "<table"
      assert html =~ "Department"
      assert html =~ "Budget"
    end
  end
end
