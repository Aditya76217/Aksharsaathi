"use client";

import { useState, useEffect } from "react";
import { useRouter } from "next/navigation";
import styles from "../login/login.module.css";

export default function ForgotPasswordPage() {
  const router = useRouter();
  
  // Wizard steps: "email" -> "otp" -> "email_confirm" -> "reset" -> "success"
  const [step, setStep] = useState<"email" | "otp" | "email_confirm" | "reset" | "success">("email");
  const [contact, setContact] = useState("");
  const [otpDigits, setOtpDigits] = useState(["", "", "", "", "", ""]);
  const [timer, setTimer] = useState(59);
  const [newPassword, setNewPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [error, setError] = useState("");
  const [isLoading, setIsLoading] = useState(false);

  // Timer countdown for OTP
  useEffect(() => {
    let intervalId: any;
    if (step === "otp" && timer > 0) {
      intervalId = setInterval(() => {
        setTimer((t) => t - 1);
      }, 1000);
    }
    return () => clearInterval(intervalId);
  }, [step, timer]);

  const handleSendOTP = (e: React.FormEvent) => {
    e.preventDefault();
    if (!contact) return;
    setIsLoading(true);
    setError("");

    setTimeout(() => {
      setIsLoading(false);
      setStep("otp");
      setTimer(59);
    }, 1000);
  };

  const handleOtpDigitChange = (index: number, val: string) => {
    if (val.length > 1) val = val.substring(val.length - 1);
    const newDigits = [...otpDigits];
    newDigits[index] = val;
    setOtpDigits(newDigits);

    // Focus next input automatically
    if (val && index < 5) {
      const nextInput = document.getElementById(`otp-${index + 1}`);
      nextInput?.focus();
    }
  };

  const handleVerifyOTP = (e: React.FormEvent) => {
    e.preventDefault();
    const code = otpDigits.join("");
    if (code.length < 6) {
      setError("Please enter the full 6-digit code.");
      return;
    }
    setIsLoading(true);
    setError("");

    // Simulate OTP validation
    setTimeout(() => {
      setIsLoading(false);
      // Proceed to Step 2: Email Verification Check
      setStep("email_confirm");
    }, 1200);
  };

  const handleResendOTP = () => {
    if (timer > 0) return;
    setTimer(59);
    setOtpDigits(["", "", "", "", "", ""]);
    setError("");
  };

  const handleSimulateEmailVerification = () => {
    setIsLoading(true);
    setTimeout(() => {
      setIsLoading(false);
      setStep("reset");
    }, 1500);
  };

  const handleResetPassword = (e: React.FormEvent) => {
    e.preventDefault();
    if (newPassword.length < 6) {
      setError("Password must be at least 6 characters.");
      return;
    }
    if (newPassword !== confirmPassword) {
      setError("Passwords do not match.");
      return;
    }
    setIsLoading(true);
    setError("");

    setTimeout(() => {
      setIsLoading(false);
      setStep("success");
    }, 1200);
  };

  return (
    <main className={styles.main}>
      <div className={styles.container}>
        <div className={`${styles.glassCard} card-glass`}>
          <div className={styles.header}>
            <span className={`${styles.logoEmoji} animate-float`}>🦉</span>
            <h1 className={styles.title}>Reset Password</h1>
            <p className={styles.subtitle}>Securing your account in the Kingdom</p>
          </div>

          {error && <div className={styles.errorAlert}>{error}</div>}

          {/* STEP 1: ENTER CONTACT */}
          {step === "email" && (
            <form className={styles.form} onSubmit={handleSendOTP}>
              <p style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", marginBottom: "10px", textAlign: "center" }}>
                Enter your registered Email or Phone number. We will send a secure 6-digit OTP to verify your identity.
              </p>
              <div className={styles.inputGroup}>
                <label htmlFor="contact">Email or Phone Number</label>
                <input
                  id="contact"
                  type="text"
                  required
                  placeholder="champion@aksharsaathi.com or +91..."
                  value={contact}
                  onChange={(e) => setContact(e.target.value)}
                  style={{ borderRadius: "12px" }}
                />
              </div>

              <button
                type="submit"
                disabled={isLoading}
                className="btn btn-primary btn-lg"
                style={{ width: "100%", marginTop: "1rem" }}
              >
                {isLoading ? "Sending OTP..." : "Get OTP Code"}
              </button>
            </form>
          )}

          {/* STEP 2: OTP VERIFICATION */}
          {step === "otp" && (
            <form className={styles.form} onSubmit={handleVerifyOTP}>
              <p style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", marginBottom: "15px", textAlign: "center" }}>
                We sent a 6-digit code to <strong>{contact}</strong>. Enter it below to unlock the next step.
              </p>
              
              <div style={{ display: "flex", justifyContent: "space-between", gap: "10px", marginBottom: "20px" }}>
                {otpDigits.map((digit, idx) => (
                  <input
                    key={idx}
                    id={`otp-${idx}`}
                    type="text"
                    pattern="[0-9]*"
                    maxLength={1}
                    value={digit}
                    onChange={(e) => handleOtpDigitChange(idx, e.target.value)}
                    style={{
                      width: "48px",
                      height: "48px",
                      fontSize: "1.5rem",
                      textAlign: "center",
                      borderRadius: "10px",
                      border: "2px solid rgba(0,0,0,0.1)",
                      background: "white",
                      fontWeight: "bold",
                      color: "var(--color-primary-dark)"
                    }}
                  />
                ))}
              </div>

              <div style={{ display: "flex", justifyContent: "space-between", fontSize: "var(--text-xs)", marginBottom: "20px" }}>
                <span style={{ color: "var(--color-text-secondary)" }}>
                  {timer > 0 ? `Resend in ${timer}s` : "Didn't receive code?"}
                </span>
                <button
                  type="button"
                  onClick={handleResendOTP}
                  disabled={timer > 0}
                  style={{
                    background: "none",
                    fontWeight: "bold",
                    color: timer > 0 ? "var(--color-text-muted)" : "var(--color-primary)",
                    cursor: timer > 0 ? "not-allowed" : "pointer"
                  }}
                >
                  Resend Code
                </button>
              </div>

              <button
                type="submit"
                disabled={isLoading}
                className="btn btn-primary btn-lg"
                style={{ width: "100%" }}
              >
                {isLoading ? "Verifying..." : "Verify OTP Code"}
              </button>

              <button
                type="button"
                className="btn btn-secondary"
                onClick={() => setStep("email")}
                style={{ width: "100%", marginTop: "10px" }}
              >
                Back
              </button>
            </form>
          )}

          {/* STEP 3: EMAIL VERIFICATION CHECK */}
          {step === "email_confirm" && (
            <div style={{ textAlign: "center", padding: "10px 0" }}>
              <span className="animate-bounce" style={{ fontSize: "3.5rem", display: "block", marginBottom: "15px" }}>✉️</span>
              <h3 style={{ fontSize: "1.2rem", color: "var(--color-primary-dark)", marginBottom: "10px" }}>
                OTP Confirmed!
              </h3>
              <p style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", marginBottom: "25px", lineHeight: "1.5" }}>
                Great job! Phone/SMS identity verified. Now, we sent an email link to confirm your mailbox ownership before allowing password reset.
              </p>

              <div style={{
                background: "rgba(24, 153, 214, 0.08)",
                border: "1px dashed var(--color-info)",
                borderRadius: "12px",
                padding: "15px",
                fontSize: "var(--text-xs)",
                color: "var(--color-text-primary)",
                marginBottom: "25px",
                textAlign: "left"
              }}>
                ℹ️ <strong>Simulating Email Flow:</strong> Normally, you would check your inbox. Click the action button below to mock clicking the verification link in your email.
              </div>

              <button
                onClick={handleSimulateEmailVerification}
                disabled={isLoading}
                className="btn btn-accent btn-lg"
                style={{ width: "100%" }}
              >
                {isLoading ? "Verifying Inbox Link..." : "Simulate Link Click 🔗"}
              </button>
            </div>
          )}

          {/* STEP 4: RESET PASSWORD */}
          {step === "reset" && (
            <form className={styles.form} onSubmit={handleResetPassword}>
              <p style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", marginBottom: "15px", textAlign: "center" }}>
                Identity fully verified! Set your new password.
              </p>
              
              <div className={styles.inputGroup}>
                <label htmlFor="new-pass">New Password</label>
                <input
                  id="new-pass"
                  type="password"
                  required
                  placeholder="Minimum 6 characters"
                  value={newPassword}
                  onChange={(e) => setNewPassword(e.target.value)}
                  style={{ borderRadius: "12px" }}
                />
              </div>

              <div className={styles.inputGroup}>
                <label htmlFor="confirm-pass">Confirm Password</label>
                <input
                  id="confirm-pass"
                  type="password"
                  required
                  placeholder="Re-enter password"
                  value={confirmPassword}
                  onChange={(e) => setConfirmPassword(e.target.value)}
                  style={{ borderRadius: "12px" }}
                />
              </div>

              <button
                type="submit"
                disabled={isLoading}
                className="btn btn-primary btn-lg"
                style={{ width: "100%", marginTop: "1rem" }}
              >
                {isLoading ? "Updating password..." : "Update Password"}
              </button>
            </form>
          )}

          {/* STEP 5: SUCCESS */}
          {step === "success" && (
            <div style={{ textAlign: "center", padding: "10px 0" }}>
              <span className="animate-bounce" style={{ fontSize: "4rem", display: "block", marginBottom: "15px" }}>🎉</span>
              <h2 style={{ fontSize: "1.6rem", color: "var(--color-primary-dark)", marginBottom: "10px" }}>
                Reset Complete!
              </h2>
              <p style={{ color: "var(--color-text-secondary)", marginBottom: "30px" }}>
                Your password has been securely reset. You can now log back into the Kingdom!
              </p>

              <button
                onClick={() => router.push("/login")}
                className="btn btn-primary btn-lg"
                style={{ width: "100%" }}
              >
                Go to Login →
              </button>
            </div>
          )}

        </div>
      </div>
    </main>
  );
}
