"use client";

import { useState, useEffect } from "react";
import styles from "./teacher.module.css";

const MOCK_ASSIGNED_STUDENTS = [
  {
    id: "1",
    name: "Arjun Kumar",
    age: 8,
    grade: "3rd",
    level: 5,
    xp: 1250,
    language: "Hindi",
    readingAccuracy: 75,
    phonicsAccuracy: 68,
    writingAccuracy: 82,
    status: "active",
    email: "arjun.kumar@demo.com",
  },
  {
    id: "2",
    name: "Priya Patel",
    age: 7,
    grade: "2nd",
    level: 3,
    xp: 650,
    language: "Hindi",
    readingAccuracy: 62,
    phonicsAccuracy: 55,
    writingAccuracy: 70,
    status: "needs_attention",
    email: "priya.patel@demo.com",
  },
];

const MOCK_UPCOMING_SESSIONS = [
  { id: "s1", studentName: "Arjun Kumar", time: "Today, 4:00 PM", topic: "Matra & Accent Sounds" },
  { id: "s2", studentName: "Priya Patel", time: "Tomorrow, 3:30 PM", topic: "Consonant Blending Games" },
];

export default function TeacherDashboard() {
  const [selectedStudentId, setSelectedStudentId] = useState<string | null>(null);
  const [isSlotModalOpen, setIsSlotModalOpen] = useState(false);
  const [slotTime, setSlotTime] = useState("");
  const [slots, setSlots] = useState([
    "Mon: 4:00 PM - 6:00 PM",
    "Tue: 3:00 PM - 5:00 PM",
    "Wed: 4:00 PM - 6:00 PM",
    "Thu: 3:00 PM - 5:00 PM"
  ]);

  const selectedStudent = MOCK_ASSIGNED_STUDENTS.find((s) => s.id === selectedStudentId);

  const handleAddSlot = () => {
    if (slotTime.trim()) {
      setSlots((prev) => [...prev, slotTime.trim()]);
      setSlotTime("");
      setIsSlotModalOpen(false);
    }
  };

  return (
    <main className={styles.main} style={{ background: "var(--gradient-bg)", minHeight: "100vh" }}>
      <header className={styles.header} style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "15px 30px", background: "white", borderBottom: "2px solid rgba(0,0,0,0.05)" }}>
        <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
          <span style={{ fontSize: "2rem" }}>🦉</span>
          <span style={{ fontFamily: "var(--font-display)", fontWeight: "bold", fontSize: "1.4rem", color: "var(--color-primary-dark)" }}>
            AksharSaathi
          </span>
        </div>
        <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
          <span style={{ fontSize: "1.5rem" }}>👩‍🏫</span>
          <span style={{ fontWeight: "bold", color: "var(--color-purple)" }}>Teacher Portal</span>
        </div>
      </header>

      <div className="container" style={{ marginTop: "30px", paddingBottom: "100px" }}>
        <div style={{ display: "grid", gridTemplateColumns: "1fr 400px", gap: "30px" }}>
          
          {/* Main Panel */}
          <div style={{ display: "flex", flexDirection: "column", gap: "30px" }}>
            
            {/* Stats row */}
            <div style={{ display: "grid", gridTemplateColumns: "repeat(3, 1fr)", gap: "20px" }}>
              <div className="card-glass" style={{ background: "white", textAlign: "center", padding: "20px" }}>
                <h3 style={{ fontSize: "2.2rem", color: "var(--color-primary-dark)" }}>{MOCK_ASSIGNED_STUDENTS.length}</h3>
                <p style={{ color: "var(--color-text-secondary)", fontSize: "var(--text-sm)" }}>Assigned Students</p>
              </div>
              <div className="card-glass" style={{ background: "white", textAlign: "center", padding: "20px" }}>
                <h3 style={{ fontSize: "2.2rem", color: "var(--color-purple)" }}>{MOCK_UPCOMING_SESSIONS.length}</h3>
                <p style={{ color: "var(--color-text-secondary)", fontSize: "var(--text-sm)" }}>Upcoming Sessions</p>
              </div>
              <div className="card-glass" style={{ background: "white", textAlign: "center", padding: "20px" }}>
                <h3 style={{ fontSize: "2.2rem", color: "var(--color-accent-dark)" }}>4.9★</h3>
                <p style={{ color: "var(--color-text-secondary)", fontSize: "var(--text-sm)" }}>Student Rating</p>
              </div>
            </div>

            {/* Students List */}
            <div className="card-glass" style={{ background: "white" }}>
              <h2 style={{ fontSize: "1.3rem", color: "var(--color-text-primary)", marginBottom: "5px" }}>Assigned Students</h2>
              <p style={{ color: "var(--color-text-secondary)", fontSize: "var(--text-sm)", marginBottom: "20px" }}>
                Select a student to view detailed performance metrics, progress indicators, and assign lessons.
              </p>
              
              <div style={{ display: "flex", flexDirection: "column", gap: "10px" }}>
                {MOCK_ASSIGNED_STUDENTS.map((student) => (
                  <div
                    key={student.id}
                    className={`${styles.studentItem} ${selectedStudentId === student.id ? styles.activeStudentItem : ""}`}
                    onClick={() => setSelectedStudentId(student.id)}
                    style={{
                      padding: "15px",
                      borderRadius: "12px",
                      border: selectedStudentId === student.id ? "2px solid var(--color-primary)" : "1px solid #E2E8F0",
                      background: selectedStudentId === student.id ? "var(--color-primary-alpha-10)" : "white",
                      cursor: "pointer",
                      display: "flex",
                      justifyContent: "space-between",
                      alignItems: "center"
                    }}
                  >
                    <div>
                      <strong style={{ display: "block", color: "var(--color-text-primary)" }}>{student.name}</strong>
                      <span style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)" }}>
                        Age {student.age} • Grade {student.grade} • Level {student.level}
                      </span>
                    </div>
                    <div style={{ display: "flex", gap: "10px", alignItems: "center" }}>
                      <span className="badge badge-primary">{student.language}</span>
                      <span
                        className="badge"
                        style={{
                          backgroundColor: student.status === "needs_attention" ? "rgba(231, 76, 60, 0.1)" : "rgba(46, 204, 113, 0.1)",
                          color: student.status === "needs_attention" ? "var(--color-error)" : "var(--color-success)",
                        }}
                      >
                        {student.status === "needs_attention" ? "⚠️ Needs Help" : "✅ Good"}
                      </span>
                    </div>
                  </div>
                ))}
              </div>
            </div>

            {/* Teaching slots */}
            <div className="card-glass" style={{ background: "white" }}>
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: "15px" }}>
                <h2 style={{ fontSize: "1.3rem", color: "var(--color-text-primary)" }}>My Availability Slots</h2>
                <button
                  type="button"
                  className="btn btn-primary btn-sm"
                  onClick={() => setIsSlotModalOpen(true)}
                >
                  + Add Slot
                </button>
              </div>
              <div style={{ display: "flex", flexWrap: "wrap", gap: "10px" }}>
                {slots.map((slot, index) => (
                  <div 
                    key={index} 
                    style={{
                      background: "var(--color-bg-secondary)",
                      border: "1px solid rgba(0,0,0,0.05)",
                      padding: "8px 12px",
                      borderRadius: "8px",
                      fontSize: "var(--text-xs)",
                      fontWeight: "bold",
                      color: "var(--color-text-primary)"
                    }}
                  >
                    {slot}
                  </div>
                ))}
              </div>
            </div>

          </div>

          {/* Right Column: Detailed Analytics & Upcoming Sessions */}
          <div style={{ display: "flex", flexDirection: "column", gap: "30px" }}>
            
            {/* Upcoming Sessions */}
            <div className="card-glass" style={{ background: "white" }}>
              <h2 style={{ fontSize: "1.2rem", color: "var(--color-text-primary)", marginBottom: "15px" }}>Upcoming Video Lessons</h2>
              <div style={{ display: "flex", flexDirection: "column", gap: "15px" }}>
                {MOCK_UPCOMING_SESSIONS.map((session) => (
                  <div key={session.id} style={{ display: "flex", justifyContent: "space-between", alignItems: "center", paddingBottom: "10px", borderBottom: "1px solid #E2E8F0" }}>
                    <div>
                      <strong style={{ display: "block", color: "var(--color-text-primary)" }}>{session.studentName}</strong>
                      <span style={{ fontSize: "var(--text-xs)", color: "#FF8C42", fontWeight: "bold" }}>{session.time}</span>
                      <p style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)", marginTop: "2px" }}>Topic: {session.topic}</p>
                    </div>
                    <button 
                      onClick={() => alert(`Launching digital room... connecting with ${session.studentName}`)}
                      className="btn btn-primary btn-sm"
                    >
                      Join
                    </button>
                  </div>
                ))}
              </div>
            </div>

            {/* Selected Student Detail */}
            {selectedStudent ? (
              <div className="card-glass" style={{ background: "white" }}>
                <h2 style={{ fontSize: "1.2rem", color: "var(--color-text-primary)", marginBottom: "20px" }}>
                  Analytics: {selectedStudent.name}
                </h2>
                
                <div style={{ display: "flex", flexDirection: "column", gap: "15px" }}>
                  <div>
                    <div style={{ display: "flex", justifyContent: "space-between", fontSize: "var(--text-xs)", marginBottom: "4px" }}>
                      <span>📖 Reading Accuracy</span>
                      <strong>{selectedStudent.readingAccuracy}%</strong>
                    </div>
                    <div style={{ background: "#E2E8F0", height: "8px", borderRadius: "99px", overflow: "hidden" }}>
                      <div style={{ background: "var(--color-primary)", width: `${selectedStudent.readingAccuracy}%`, height: "100%" }}></div>
                    </div>
                  </div>

                  <div>
                    <div style={{ display: "flex", justifyContent: "space-between", fontSize: "var(--text-xs)", marginBottom: "4px" }}>
                      <span>🔤 Phonics Accuracy</span>
                      <strong>{selectedStudent.phonicsAccuracy}%</strong>
                    </div>
                    <div style={{ background: "#E2E8F0", height: "8px", borderRadius: "99px", overflow: "hidden" }}>
                      <div style={{ background: "var(--color-secondary)", width: `${selectedStudent.phonicsAccuracy}%`, height: "100%" }}></div>
                    </div>
                  </div>

                  <div>
                    <div style={{ display: "flex", justifyContent: "space-between", fontSize: "var(--text-xs)", marginBottom: "4px" }}>
                      <span>✍️ Writing Accuracy</span>
                      <strong>{selectedStudent.writingAccuracy}%</strong>
                    </div>
                    <div style={{ background: "#E2E8F0", height: "8px", borderRadius: "99px", overflow: "hidden" }}>
                      <div style={{ background: "var(--color-accent)", width: `${selectedStudent.writingAccuracy}%`, height: "100%" }}></div>
                    </div>
                  </div>
                </div>

                <div style={{
                  marginTop: "20px",
                  padding: "15px",
                  background: "var(--color-bg-secondary)",
                  borderRadius: "12px",
                  fontSize: "var(--text-xs)",
                  display: "flex",
                  flexDirection: "column",
                  gap: "8px"
                }}>
                  <div><strong>Student Email:</strong> {selectedStudent.email}</div>
                  <div><strong>Learning XP:</strong> {selectedStudent.xp} XP</div>
                  <div><strong>Age & Grade:</strong> Age {selectedStudent.age} • {selectedStudent.grade} Grade</div>
                </div>

                <div style={{ display: "flex", gap: "10px", marginTop: "20px" }}>
                  <button 
                    onClick={() => alert(`Assigned sound blend lessons to ${selectedStudent.name}`)}
                    className="btn btn-primary" 
                    style={{ flex: 1 }}
                  >
                    Assign Lesson
                  </button>
                  <button 
                    onClick={() => alert(`Drafting email to ${selectedStudent.email}...`)}
                    className="btn btn-secondary" 
                    style={{ flex: 1 }}
                  >
                    Email Student
                  </button>
                </div>
              </div>
            ) : (
              <div className="card-glass" style={{ background: "white", textAlign: "center", padding: "40px 20px", color: "var(--color-text-secondary)" }}>
                <span style={{ fontSize: "3rem", display: "block", marginBottom: "10px" }}>📊</span>
                <p>Select a student from the list to view detailed literacy stats and performance alerts.</p>
              </div>
            )}

          </div>

        </div>
      </div>

      {/* Add Slot Modal */}
      {isSlotModalOpen && (
        <div style={{
          position: "fixed",
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          background: "rgba(0,0,0,0.5)",
          display: "flex",
          alignItems: "center",
          justifyContent: "center",
          zIndex: 100,
          padding: "20px"
        }}>
          <div className="card-glass" style={{ maxWidth: "400px", width: "100%", background: "white" }}>
            <h3 style={{ marginBottom: "15px", color: "var(--color-primary-dark)" }}>Add Availability Slot</h3>
            <input
              type="text"
              placeholder="e.g. Fri: 3:00 PM - 5:00 PM"
              value={slotTime}
              onChange={(e) => setSlotTime(e.target.value)}
              style={{
                width: "100%",
                padding: "10px",
                borderRadius: "10px",
                border: "1px solid #E2E8F0",
                marginBottom: "20px"
              }}
            />
            <div style={{ display: "flex", gap: "10px", justifyContent: "flex-end" }}>
              <button
                type="button"
                className="btn btn-secondary btn-sm"
                onClick={() => setIsSlotModalOpen(false)}
              >
                Cancel
              </button>
              <button
                type="button"
                className="btn btn-primary btn-sm"
                onClick={handleAddSlot}
              >
                Save Slot
              </button>
            </div>
          </div>
        </div>
      )}
    </main>
  );
}
