"use client";

import { useState } from "react";

const API_URL = process.env.NEXT_PUBLIC_API_URL ?? "http://localhost:8000";

export default function Home() {
  const [message, setMessage] = useState("");
  const [answer, setAnswer] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  async function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (!message.trim()) return;
    setBusy(true);
    setAnswer("");
    setError("");
    try {
      const response = await fetch(`${API_URL}/v1/chat`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ message }),
      });
      if (!response.ok) throw new Error(`API returned ${response.status}`);
      const data = await response.json();
      setAnswer(data.response);
    } catch {
      setError("Could not reach the API. Start the backend and try again.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <main className="shell">
      <header className="topbar"><div className="brandMark">M</div><span>Medical AI</span><span className="status">Foundation v0.1</span></header>
      <section className="hero">
        <p className="eyebrow">MEDICAL INTELLIGENCE • RESEARCH FOUNDATION</p>
        <h1>Medical knowledge,<br /><em>made more accessible.</em></h1>
        <p className="intro">A research and education platform foundation. The model is not connected yet.</p>
        <form className="composer" onSubmit={submit}>
          <label htmlFor="question">Ask a general medical-education question</label>
          <textarea id="question" value={message} onChange={(e) => setMessage(e.target.value)} maxLength={4000} placeholder="Enter a question for the development placeholder..." />
          <button disabled={busy || !message.trim()}>{busy ? "Sending..." : "Send question"}</button>
        </form>
        {answer && <div className="result"><strong>Foundation response</strong><p>{answer}</p></div>}
        {error && <p className="error">{error}</p>}
        <p className="disclaimer">Not for diagnosis, treatment, medication decisions, or emergencies. Do not enter identifiable patient information. Responses are placeholder-only until a validated model is integrated.</p>
      </section>
      <footer>Built as an extensible foundation • Not a medical device</footer>
    </main>
  );
}
