export component LoadingSpinner({ message = "Loading..." }: { message?: string }) {
  <div class="spinner-wrap">
    <div class="spinner" />
    <p class="spinner-msg">{message}</p>
  </div>

  <style>
    .spinner-wrap {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 3rem 1rem;
      gap: 1rem;
    }
    .spinner {
      width: 44px;
      height: 44px;
      border: 4px solid #dde2ec;
      border-top-color: #4a6fa5;
      border-radius: 50%;
      animation: tsrx-spin 0.75s linear infinite;
    }
    .spinner-msg {
      color: #7a859a;
      font-size: 0.9rem;
      margin: 0;
    }
    @keyframes tsrx-spin {
      to {
        transform: rotate(360deg);
      }
    }
  </style>
}
