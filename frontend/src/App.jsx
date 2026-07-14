function App() {
  return (
    <div className="app-shell">
      <iframe
        src="/spasht-voice-to-text.html"
        title="Spasht speech capture"
        allow="microphone"
        sandbox="allow-scripts allow-same-origin allow-forms allow-popups"
        className="app-frame"
      />
    </div>
  );
}

export default App;
