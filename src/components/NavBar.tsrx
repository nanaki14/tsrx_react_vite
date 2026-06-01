import { Link } from "@tanstack/react-router"

export component NavBar() {
  <nav class="nav">
    <div class="nav-brand">
      <Link to="/">{"TSRX Posts"}</Link>
    </div>
    <ul class="nav-links">
      <li>
        <Link to="/" activeProps={{ class: "active" }}>
          {"Home"}
        </Link>
      </li>
      <li>
        <Link to="/about" activeProps={{ class: "active" }}>
          {"About"}
        </Link>
      </li>
    </ul>
  </nav>

  <style>
    .nav {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0.875rem 2rem;
      background: #1a1a2e;
      color: #fff;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.25);
    }
    .nav-brand a {
      font-size: 1.2rem;
      font-weight: 700;
      color: #fff;
      text-decoration: none;
      letter-spacing: 0.01em;
    }
    .nav-links {
      display: flex;
      gap: 1.5rem;
      list-style: none;
      margin: 0;
      padding: 0;
    }
    .nav-links a {
      color: #b0b8cc;
      text-decoration: none;
      font-size: 0.95rem;
      transition: color 0.15s;
    }
    .nav-links a:hover,
    .nav-links a.active {
      color: #fff;
    }
  </style>
}
