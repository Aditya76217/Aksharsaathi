"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import styles from "../login/login.module.css";

const MOCK_TEACHERS = [
  { name: "Ms. Priya Sharma", avatar: "👩‍🏫", languages: ["Hindi", "English"], spec: "Dyslexia Support & Cognitive Reading", rating: "4.9★" },
  { name: "Mr. Rajesh Kumar", avatar: "👨‍🏫", languages: ["Hindi", "Marathi"], spec: "Speech Therapy & Sound Articulation", rating: "4.8★" },
  { name: "Mrs. Ananya Sen", avatar: "👩‍🏫", languages: ["Bengali", "English"], spec: "Phonics Instruction & Visual Learning", rating: "4.9★" },
  { name: "Mr. Vikram Pillai", avatar: "👨‍🏫", languages: ["Tamil", "English"], spec: "Linguistic Accent Training & Games", rating: "4.7★" },
];

export default function RegisterPage() {
  const router = useRouter();
  const [role, setRole] = useState<"student" | "teacher">("student");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  
  // Student specific inputs
  const [age, setAge] = useState("");
  const [grade, setGrade] = useState("");
  const [preferredLang, setPreferredLang] = useState("Hindi");

  // Teacher specific inputs
  const [phone, setPhone] = useState("");
  const [specialization, setSpecialization] = useState("");

  // AI Allocation states
  const [allocationStep, setAllocationStep] = useState<"idle" | "allocating" | "matched">("idle");
  const [allocationProgress, setAllocationProgress] = useState(0);
  const [matchedTeacher, setMatchedTeacher] = useState<any>(null);
  const [allocStatusText, setAllocStatusText] = useState("");

  const handleRegisterSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    
    if (role === "teacher") {
      setAllocationStep("matched");
      setMatchedTeacher(null); // Teachers don't get allocated a teacher
      return;
    }

    // Students go through the AI Teacher Allocation flow
    setAllocationStep("allocating");
    setAllocationProgress(0);
    setAllocStatusText("Initializing AI Allocation System...");

    // Phase 1: Analyze profile
    setTimeout(() => {
      setAllocationProgress(30);
      setAllocStatusText(`Analyzing Student Profile (Age: ${age}, Grade: ${grade}, Language: ${preferredLang})...`);
    }, 1000);

    // Phase 2: Scanning teachers
    setTimeout(() => {
      setAllocationProgress(65);
      setAllocStatusText("Scanning certified dyslexia specialist availability...");
    }, 2200);

    // Phase 3: Match and allocate
    setTimeout(() => {
      setAllocationProgress(100);
      setAllocStatusText("Perfect match identified! Finalizing assignment records...");
      
      // Select best match based on preferred language
      let selected = MOCK_TEACHERS[0]; // Default Ms. Priya
      if (preferredLang === "Bengali") selected = MOCK_TEACHERS[2];
      else if (preferredLang === "Marathi") selected = MOCK_TEACHERS[1];
      else if (preferredLang === "Tamil") selected = MOCK_TEACHERS[3];
      
      setMatchedTeacher(selected);
      setAllocationStep("matched");
    }, 3500);
  };

  const handleStartJourney = () => {
    // Route to dashboard
    if (role === "teacher") {
      router.push("/dashboard/teacher");
    } else {
      // Store matched teacher locally to display in Student Dashboard
      if (matchedTeacher) {
        localStorage.setItem("assignedTeacher", JSON.stringify(matchedTeacher));
      }
      localStorage.setItem("studentProfile", JSON.stringify({ name, age, grade, preferredLang }));
      router.push("/dashboard/student");
    }
  };

  return (
    <main className={styles.main} style={{ background: "var(--gradient-bg)", minHeight: "100vh" }}>
      <div className={styles.container}>
        <div className={`${styles.glassCard} card-glass`}>
          
          {allocationStep === "idle" && (
            <>
              <div className={styles.header}>
                <span className={`${styles.logoEmoji} animate-float`}>🦉</span>
                <h1 className={styles.title}>AksharSaathi</h1>
                <p className={styles.subtitle}>Begin your reading adventure!</p>
              </div>

              {/* Toggle Selector */}
              <div className={styles.roleSelector} style={{ gridTemplateColumns: "repeat(2, 1fr)" }}>
                <button
                  type="button"
                  className={`${styles.roleBtn} ${role === "student" ? styles.activeRole : ""}`}
                  onClick={() => setRole("student")}
                  style={{
                    backgroundColor: role === "student" ? "var(--color-primary)" : "transparent",
                    color: role === "student" ? "white" : "var(--color-text-secondary)"
                  }}
                >
                  👦 Join as Student
                </button>
                <button
                  type="button"
                  className={`${styles.roleBtn} ${role === "teacher" ? styles.activeRole : ""}`}
                  onClick={() => setRole("teacher")}
                  style={{
                    backgroundColor: role === "teacher" ? "var(--color-purple)" : "transparent",
                    color: role === "teacher" ? "white" : "var(--color-text-secondary)"
                  }}
                >
                  👩‍🏫 Join as Teacher
                </button>
              </div>

              <form className={styles.form} onSubmit={handleRegisterSubmit}>
                <div className={styles.inputGroup}>
                  <label htmlFor="name">Full Name</label>
                  <input
                    id="name"
                    type="text"
                    required
                    placeholder="Enter your name"
                    value={name}
                    onChange={(e) => setName(e.target.value)}
                    style={{ borderRadius: "12px" }}
                  />
                </div>

                <div className={styles.inputGroup}>
                  <label htmlFor="email">Email Address</label>
                  <input
                    id="email"
                    type="email"
                    required
                    placeholder="champion@aksharsaathi.com"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    style={{ borderRadius: "12px" }}
                  />
                </div>

                <div className={styles.inputGroup}>
                  <label htmlFor="password">Password</label>
                  <input
                    id="password"
                    type="password"
                    required
                    placeholder="Minimum 6 characters"
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    style={{ borderRadius: "12px" }}
                  />
                </div>

                {role === "student" ? (
                  <>
                    <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: "10px" }}>
                      <div className={styles.inputGroup}>
                        <label htmlFor="age">Age</label>
                        <input
                          id="age"
                          type="number"
                          required
                          placeholder="e.g. 8"
                          value={age}
                          onChange={(e) => setAge(e.target.value)}
                          style={{ borderRadius: "12px" }}
                        />
                      </div>
                      <div className={styles.inputGroup}>
                        <label htmlFor="grade">Grade</label>
                        <input
                          id="grade"
                          type="text"
                          required
                          placeholder="e.g. 3rd"
                          value={grade}
                          onChange={(e) => setGrade(e.target.value)}
                          style={{ borderRadius: "12px" }}
                        />
                      </div>
                    </div>
                    <div className={styles.inputGroup}>
                      <label htmlFor="lang">Preferred Language</label>
                      <select
                        id="lang"
                        value={preferredLang}
                        onChange={(e) => setPreferredLang(e.target.value)}
                        style={{
                          padding: "var(--space-3) var(--space-4)",
                          borderRadius: "12px",
                          border: "1px solid rgba(0, 0, 0, 0.1)",
                          background: "white"
                        }}
                      >
                        <option value="Hindi">Hindi (हिन्दी)</option>
                        <option value="Bengali">Bengali (বাংলা)</option>
                        <option value="Marathi">Marathi (मराठी)</option>
                        <option value="Tamil">Tamil (தமிழ்)</option>
                        <option value="English">English</option>
                      </select>
                    </div>
                  </>
                ) : (
                  <>
                    <div className={styles.inputGroup}>
                      <label htmlFor="phone">Phone Number</label>
                      <input
                        id="phone"
                        type="tel"
                        required
                        placeholder="+91 XXXXX XXXXX"
                        value={phone}
                        onChange={(e) => setPhone(e.target.value)}
                        style={{ borderRadius: "12px" }}
                      />
                    </div>
                    <div className={styles.inputGroup}>
                      <label htmlFor="spec">Specialization</label>
                      <input
                        id="spec"
                        type="text"
                        required
                        placeholder="e.g. Dyslexia Support, Phonics"
                        value={specialization}
                        onChange={(e) => setSpecialization(e.target.value)}
                        style={{ borderRadius: "12px" }}
                      />
                    </div>
                  </>
                )}

                <button
                  type="submit"
                  className={`btn btn-lg ${role === "student" ? "btn-primary" : "btn-accent"}`}
                  style={{ width: "100%", marginTop: "1rem" }}
                >
                  {role === "student" ? "Find My Teacher ✨" : "Register Account"}
                </button>
              </form>

              <p className={styles.footerText} style={{ marginTop: "1.5rem" }}>
                Already registered? <a href="/login" style={{ color: "var(--color-primary-dark)" }}>Sign In</a>
              </p>
            </>
          )}

          {/* AI ALLOCATION SCREEN */}
          {allocationStep === "allocating" && (
            <div style={{ textAlign: "center", padding: "20px 0" }}>
              <span className="animate-pulse-ring" style={{
                fontSize: "4rem",
                display: "inline-block",
                padding: "20px",
                borderRadius: "50%",
                background: "var(--color-primary-alpha-20)",
                marginBottom: "20px"
              }}>
                🧠
              </span>
              <h2 style={{ fontSize: "1.8rem", color: "var(--color-primary-dark)", marginBottom: "10px" }}>
                AI Allocation Engine
              </h2>
              <p style={{ color: "var(--color-text-secondary)", marginBottom: "30px" }}>
                Matching you with the most suitable personal teacher...
              </p>

              {/* Progress bar */}
              <div style={{
                background: "rgba(0,0,0,0.05)",
                height: "16px",
                borderRadius: "99px",
                width: "100%",
                overflow: "hidden",
                marginBottom: "20px"
              }}>
                <div style={{
                  background: "var(--gradient-primary)",
                  height: "100%",
                  width: `${allocationProgress}%`,
                  transition: "width 0.4s ease",
                  borderRadius: "99px"
                }}></div>
              </div>

              <div style={{
                fontStyle: "italic",
                fontSize: "var(--text-sm)",
                color: "var(--color-text-primary)",
                fontWeight: "bold",
                minHeight: "40px"
              }}>
                {allocStatusText}
              </div>
            </div>
          )}

          {/* MATCHED SCREEN */}
          {allocationStep === "matched" && (
            <div style={{ textAlign: "center", padding: "10px 0" }}>
              {matchedTeacher ? (
                <>
                  <span className="animate-bounce" style={{ fontSize: "4rem", display: "block", marginBottom: "10px" }}>🎉</span>
                  <h2 style={{ fontSize: "1.8rem", color: "var(--color-primary-dark)", marginBottom: "5px" }}>
                    Teacher Assigned!
                  </h2>
                  <p style={{ color: "var(--color-text-secondary)", marginBottom: "25px" }}>
                    Our AI has matched you with a specialized learning guide!
                  </p>

                  {/* Teacher card */}
                  <div style={{
                    background: "rgba(255, 255, 255, 0.9)",
                    borderRadius: "20px",
                    padding: "25px",
                    border: "2px solid var(--color-primary-alpha-30)",
                    boxShadow: "var(--shadow-md)",
                    marginBottom: "30px",
                    textAlign: "left"
                  }}>
                    <div style={{ display: "flex", alignItems: "center", gap: "15px", marginBottom: "15px" }}>
                      <span style={{ fontSize: "3rem", background: "var(--color-bg-secondary)", padding: "10px", borderRadius: "15px" }}>
                        {matchedTeacher.avatar}
                      </span>
                      <div>
                        <h3 style={{ fontSize: "1.3rem", color: "var(--color-text-primary)" }}>{matchedTeacher.name}</h3>
                        <span className="badge badge-primary">{matchedTeacher.rating}</span>
                      </div>
                    </div>
                    
                    <div style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", display: "flex", flexDirection: "column", gap: "5px" }}>
                      <div><strong>Specialty:</strong> {matchedTeacher.spec}</div>
                      <div><strong>Languages:</strong> {matchedTeacher.languages.join(" & ")}</div>
                    </div>
                  </div>
                </>
              ) : (
                <>
                  <span className="animate-bounce" style={{ fontSize: "4rem", display: "block", marginBottom: "10px" }}>🏆</span>
                  <h2 style={{ fontSize: "1.8rem", color: "var(--color-purple)", marginBottom: "5px" }}>
                    Teacher Account Created!
                  </h2>
                  <p style={{ color: "var(--color-text-secondary)", marginBottom: "25px" }}>
                    Welcome to the AksharSaathi Educator Guild.
                  </p>
                </>
              )}

              <button
                onClick={handleStartJourney}
                className="btn btn-primary btn-lg"
                style={{ width: "100%" }}
              >
                Let's Start! →
              </button>
            </div>
          )}

        </div>
      </div>
    </main>
  );
}
