"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import styles from "./login.module.css";

export default function LoginPage() {
  const router = useRouter();
  const [role, setRole] = useState<"student" | "teacher">("student");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    setIsLoading(true);
    setError("");

    // Simulate secure login process
    setTimeout(() => {
      setIsLoading(false);
      if (role === "teacher") {
        router.push("/dashboard/teacher");
      } else {
        router.push("/dashboard/student");
      }
    }, 1200);
  };

  return (
    <main className={styles.main}>
      <div className={styles.container}>
        <div className={`${styles.glassCard} card-glass`}>
          <div className={styles.header}>
            <span className={`${styles.logoEmoji} animate-float`}>🦉</span>
            <h1 className={styles.title}>AksharSaathi</h1>
            <p className={styles.subtitle}>Sign in to continue your adventure!</p>
          </div>

          {/* Toggle selector: Student / Teacher */}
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
              👦 Student Login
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
              👩‍🏫 Teacher Login
            </button>
          </div>

          {error && <div className={styles.errorAlert}>{error}</div>}

          <form className={styles.form} onSubmit={handleLogin}>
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
                placeholder="••••••••"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                style={{ borderRadius: "12px" }}
              />
            </div>

            <div className={styles.forgotPass}>
              <a href="/forgot-password">Forgot Password?</a>
            </div>

            <button
              type="submit"
              disabled={isLoading}
              className={`btn btn-lg ${role === "student" ? "btn-primary" : "btn-accent"}`}
              style={{ width: "100%", marginTop: "0.5rem" }}
            >
              {isLoading ? "Checking map..." : "Enter Portal →"}
            </button>
          </form>

          <div className={styles.divider}>
            <span>or use magic credentials</span>
          </div>

          <div className={styles.socialGrid}>
            <button
              type="button"
              className={styles.socialBtn}
              onClick={() => {
                setEmail(role === "student" ? "student@demo.com" : "teacher@demo.com");
                setPassword("123456");
              }}
              style={{ gridColumn: "span 2", borderRadius: "12px", background: "rgba(255, 255, 255, 0.9)" }}
            >
              🪄 Autofill Demo Credentials
            </button>
          </div>

          <p className={styles.footerText}>
            New to the Kingdom? <a href="/register" style={{ color: "var(--color-primary-dark)" }}>Sign Up</a>
          </p>
        </div>
      </div>
    </main>
  );
}
