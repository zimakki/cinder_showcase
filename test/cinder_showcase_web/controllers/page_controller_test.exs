defmodule CinderShowcaseWeb.PageControllerTest do
  use CinderShowcaseWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Cinder"
  end
end
