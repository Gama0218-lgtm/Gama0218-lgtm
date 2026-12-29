import React, { useMemo, useState } from "react";

const INVESTIGATIONS = [
  {
    id: "INV-001",
    title: "Chapter 9/10 structural overlap",
    status: "Open",
    priority: "Critical",
    evidence: "700-line overlap confirmed",
    next: "Resolve duplicate section boundaries",
  },
  {
    id: "INV-002",
    title: "Sensory concentration",
    status: "Active",
    priority: "High",
    evidence: "Jasmine, napalm, and diesel are present but diffused",
    next: "Concentrate anchors in high-weight chapters",
  },
  {
    id: "INV-003",
    title: "Yerba buena evidence gap",
    status: "Ready",
    priority: "High",
    evidence: "One occurrence confirmed across 245,574 words",
    next: "Insert verified medical or domestic context",
  },
];

const ARTIFACT_TYPES = [
  ["Investigations", "Structured hypotheses and unresolved questions"],
  ["Evidence", "Source notes, quotations, provenance, and confidence"],
  ["Reports", "Audit summaries and publication-ready findings"],
  ["Artifacts", "Drafts, exports, figures, tables, and working datasets"],
];

export default function ResearchHubTab() {
  const [filter, setFilter] = useState("All");
  const visible = useMemo(
    () => INVESTIGATIONS.filter((item) => filter === "All" || item.status === filter),
    [filter]
  );

  return (
    <div>
      <h2 style={{ margin: "0 0 6px", fontSize: "1.4rem" }}>🔬 Research Hub</h2>
      <p className="intro" style={{ marginTop: 0 }}>
        A repository-native workspace for investigations, evidence, reports, and reusable
        research artifacts. Use Zed's Agent Panel to add findings, then preserve the result
        here with sources and explicit confidence.
      </p>

      <div style={{
        display: "grid",
        gridTemplateColumns: "repeat(auto-fit, minmax(180px, 1fr))",
        gap: 12,
        marginBottom: 18,
      }}>
        {ARTIFACT_TYPES.map(([title, detail]) => (
          <div key={title} style={{
            background: "white",
            border: "1px solid #e2e6ea",
            borderRadius: 8,
            padding: 16,
          }}>
            <strong style={{ display: "block", marginBottom: 6 }}>{title}</strong>
            <span style={{ color: "#667085", fontSize: 13 }}>{detail}</span>
          </div>
        ))}
      </div>

      <div style={{ display: "flex", gap: 8, marginBottom: 12, flexWrap: "wrap" }}>
        {["All", "Open", "Active", "Ready"].map((status) => (
          <button
            key={status}
            className={`tab-button ${filter === status ? "active" : ""}`}
            onClick={() => setFilter(status)}
          >
            {status}
          </button>
        ))}
      </div>

      <div style={{ display: "grid", gap: 10 }}>
        {visible.map((item) => (
          <article key={item.id} style={{
            background: "white",
            borderLeft: `4px solid ${item.priority === "Critical" ? "#e0524e" : "#f39c12"}`,
            borderRadius: 8,
            boxShadow: "0 2px 8px rgba(0,0,0,.08)",
            padding: 16,
          }}>
            <div style={{ display: "flex", justifyContent: "space-between", gap: 12, flexWrap: "wrap" }}>
              <strong>{item.id} · {item.title}</strong>
              <span style={{ color: "#667085", fontSize: 12 }}>{item.status} · {item.priority}</span>
            </div>
            <p style={{ margin: "10px 0 4px", color: "#44546a" }}>
              <strong>Evidence:</strong> {item.evidence}
            </p>
            <p style={{ color: "#44546a" }}>
              <strong>Next pattern check:</strong> {item.next}
            </p>
          </article>
        ))}
      </div>
    </div>
  );
}
