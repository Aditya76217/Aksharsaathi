"use client";

import { useState, useEffect } from "react";
import styles from "./page.module.css";

const FEATURES = [
  {
    emoji: "📖",
    title: "Interactive Reading",
    description:
      "Dyslexia-friendly text with adjustable fonts, spacing, and color overlays. Word-by-word highlighting with Text-to-Speech support.",
    color: "#6C63FF",
  },
  {
    emoji: "🔤",
    title: "Phonics Games",
    description:
      "Master sound-letter correspondence with engaging games. Practice matras, blending, and phoneme segmentation for Indian scripts.",
    color: "#FF6B6B",
  },
  {
    emoji: "✍️",
    title: "Writing & Tracing",
    description:
      "Canvas-based letter tracing with stroke guidance and real-time feedback. Build writing confidence step by step.",
    color: "#4ECDC4",
  },
  {
    emoji: "📚",
    title: "Vocabulary Builder",
    description:
      "Learn new words through flashcards, picture associations, and contextual stories. Spaced repetition for better retention.",
    color: "#FFD93D",
  },
  {
    emoji: "🗺️",
    title: "Story-Driven Quests",
    description:
      "Embark on adventures with Akshar the Owl! Complete reading challenges woven into exciting narratives.",
    color: "#845EC2",
  },
  {
    emoji: "👩‍🏫",
    title: "Personal Teachers",
    description:
      "Connect with qualified teachers for 1-on-1 online sessions. Get personalized guidance tailored to your child's needs.",
    color: "#FF8C42",
  },
];

const LANGUAGES = [
  { name: "हिन्दी", english: "Hindi" },
  { name: "বাংলা", english: "Bengali" },
  { name: "தமிழ்", english: "Tamil" },
  { name: "తెలుగు", english: "Telugu" },
  { name: "मराठी", english: "Marathi" },
  { name: "ગુજરાતી", english: "Gujarati" },
  { name: "ಕನ್ನಡ", english: "Kannada" },
  { name: "മലയാളം", english: "Malayalam" },
  { name: "ਪੰਜਾਬੀ", english: "Punjabi" },
  { name: "ଓଡ଼ିଆ", english: "Odia" },
  { name: "অসমীয়া", english: "Assamese" },
  { name: "اردو", english: "Urdu" },
];

const STATS = [
  { value: "22+", label: "Indian Languages" },
  { value: "10M+", label: "Children Affected" },
  { value: "100%", label: "Free to Use" },
  { value: "4.9★", label: "User Rating" },
];

export default function LandingPage() {
  const [isVisible, setIsVisible] = useState(false);

  useEffect(() => {
    setIsVisible(true);
  }, []);

  return (
    <main className={styles.main}>
      {/* Navigation */}
      <nav className={styles.nav}>
        <div className={styles.navContainer}>
          <div className={styles.logo}>
            <span className={styles.logoEmoji}>🦉</span>
            <span className={styles.logoText}>AksharSaathi</span>
          </div>
          <div className={styles.navLinks}>
            <a href="#features">Features</a>
            <a href="#languages">Languages</a>
            <a href="#teachers">Teachers</a>
            <a href="/login" className="btn btn-primary">
              Get Started
            </a>
          </div>
        </div>
      </nav>

      {/* Hero Section */}
      <section className={styles.hero}>
        <div className={styles.heroContainer}>
          <div
            className={`${styles.heroContent} ${isVisible ? styles.visible : ""}`}
          >
            <div className={styles.heroBadge}>
              <span>✨</span> Empowering Young Readers Across India
            </div>
            <h1 className={styles.heroTitle}>
              Every Child
              <br />
              <span className={styles.heroGradientText}>Deserves to Read</span>
            </h1>
            <p className={styles.heroDescription}>
              AksharSaathi is a gamified, AI-powered learning companion designed
              to help Indian children with dyslexia develop reading and writing
              skills across <strong>22+ Indian languages</strong>.
            </p>
            <div className={styles.heroCtas}>
              <a href="/login" className="btn btn-primary btn-lg">
                Start Learning Free →
              </a>
              <a href="#features" className="btn btn-secondary btn-lg">
                Explore Features
              </a>
            </div>
            <div className={styles.heroStats}>
              {STATS.map((stat) => (
                <div key={stat.label} className={styles.heroStat}>
                  <span className={styles.heroStatValue}>{stat.value}</span>
                  <span className={styles.heroStatLabel}>{stat.label}</span>
                </div>
              ))}
            </div>
          </div>
          <div
            className={`${styles.heroVisual} ${isVisible ? styles.visible : ""}`}
          >
            <div className={styles.heroMascot}>
              <div className={styles.mascotCircle}>
                <span className={styles.mascotEmoji}>🦉</span>
              </div>
              <div className={styles.floatingBadge} style={{ top: "10%", right: "5%" }}>📖</div>
              <div className={styles.floatingBadge} style={{ bottom: "20%", left: "0%" }}>🔤</div>
              <div className={styles.floatingBadge} style={{ top: "40%", right: "-5%" }}>⭐</div>
              <div className={styles.floatingBadge} style={{ bottom: "5%", right: "20%" }}>✍️</div>
            </div>
          </div>
        </div>
      </section>

      {/* Features Section */}
      <section id="features" className={styles.features}>
        <div className="container">
          <h2 className="section-title">
            Everything Your Child Needs to{" "}
            <span className={styles.heroGradientText}>Thrive</span>
          </h2>
          <p className="section-subtitle">
            Scientifically designed learning modules with dyslexia-friendly
            interfaces, gamification, and AI-powered personalization.
          </p>
          <div className={styles.featuresGrid}>
            {FEATURES.map((feature, index) => (
              <div
                key={feature.title}
                className={styles.featureCard}
                style={
                  {
                    "--feature-color": feature.color,
                    animationDelay: `${index * 0.1}s`,
                  } as React.CSSProperties
                }
              >
                <div className={styles.featureIcon}>{feature.emoji}</div>
                <h3 className={styles.featureTitle}>{feature.title}</h3>
                <p className={styles.featureDescription}>
                  {feature.description}
                </p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* How It Works */}
      <section className={styles.howItWorks}>
        <div className="container">
          <h2 className="section-title">How AksharSaathi Works</h2>
          <p className="section-subtitle">
            A simple 3-step journey to transform your child&apos;s learning
            experience
          </p>
          <div className={styles.stepsGrid}>
            <div className={styles.step}>
              <div className={styles.stepNumber}>1</div>
              <h3>Set Up Profile</h3>
              <p>
                Choose language, set accessibility preferences (font, spacing,
                color overlay), and customize the experience.
              </p>
            </div>
            <div className={styles.stepConnector}>→</div>
            <div className={styles.step}>
              <div className={styles.stepNumber}>2</div>
              <h3>Start Learning</h3>
              <p>
                Dive into interactive reading, phonics, writing, and vocabulary
                modules through fun story-driven quests.
              </p>
            </div>
            <div className={styles.stepConnector}>→</div>
            <div className={styles.step}>
              <div className={styles.stepNumber}>3</div>
              <h3>Track & Grow</h3>
              <p>
                Students track XP, streaks and unlock badges, while teachers monitor progress through detailed analytics.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Languages */}
      <section id="languages" className={styles.languages}>
        <div className="container">
          <h2 className="section-title">
            Supporting{" "}
            <span className={styles.heroGradientText}>All Indian Languages</span>
          </h2>
          <p className="section-subtitle">
            From Devanagari to Dravidian scripts — AksharSaathi supports India&apos;s
            rich linguistic diversity
          </p>
          <div className={styles.languagesGrid}>
            {LANGUAGES.map((lang) => (
              <div key={lang.english} className={styles.languageCard}>
                <span className={styles.languageNative}>{lang.name}</span>
                <span className={styles.languageEnglish}>{lang.english}</span>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Teacher Section */}
      <section id="teachers" className={styles.teacherSection}>
        <div className="container">
          <div className={styles.teacherGrid}>
            <div className={styles.teacherContent}>
              <div className={styles.heroBadge}>
                <span>👩‍🏫</span> Personal Teaching Support
              </div>
              <h2 className={styles.teacherTitle}>
                Connect with{" "}
                <span className={styles.heroGradientText}>
                  Qualified Teachers
                </span>
              </h2>
              <p className={styles.teacherDescription}>
                AksharSaathi connects children with specialized teachers who can
                provide 1-on-1 online sessions. Teachers are assigned by the
                platform based on the child&apos;s needs, language, and learning
                patterns.
              </p>
              <ul className={styles.teacherFeatures}>
                <li>✅ Personalized 1-on-1 video sessions</li>
                <li>✅ Teachers specialized in dyslexia support</li>
                <li>✅ Automatic student-teacher matching</li>
                <li>✅ Progress tracking & session notes</li>
                <li>✅ Flexible scheduling for convenience</li>
              </ul>
              <div style={{ display: "flex", gap: "1rem", marginTop: "1.5rem" }}>
                <a href="/login" className="btn btn-primary">
                  Find a Teacher
                </a>
                <a href="/register" className="btn btn-secondary">
                  Join as Teacher
                </a>
              </div>
            </div>
            <div className={styles.teacherVisual}>
              <div className={styles.teacherCard}>
                <div className={styles.teacherAvatar}>👩‍🏫</div>
                <h4>Ms. Priya Sharma</h4>
                <p>Dyslexia Specialist • Hindi & English</p>
                <div className={styles.teacherStats}>
                  <span>⭐ 4.9</span>
                  <span>📚 120 sessions</span>
                </div>
              </div>
              <div className={styles.teacherCard}>
                <div className={styles.teacherAvatar}>👨‍🏫</div>
                <h4>Mr. Rajesh Kumar</h4>
                <p>Speech Therapist • Hindi & Marathi</p>
                <div className={styles.teacherStats}>
                  <span>⭐ 4.8</span>
                  <span>📚 95 sessions</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className={styles.cta}>
        <div className="container">
          <div className={styles.ctaCard}>
            <h2>
              Ready to Start Your Child&apos;s{" "}
              <span className={styles.heroGradientText}>Learning Adventure?</span>
            </h2>
            <p>
              Join thousands of families across India who are empowering their
              children with AksharSaathi. It&apos;s free and always will be.
            </p>
            <div className={styles.ctaButtons}>
              <a href="/register" className="btn btn-primary btn-lg">
                Create Free Account →
              </a>
              <a href="/login" className="btn btn-secondary btn-lg">
                Sign In
              </a>
            </div>
          </div>
        </div>
      </section>

      {/* Footer */}
      <footer className={styles.footer}>
        <div className="container">
          <div className={styles.footerGrid}>
            <div className={styles.footerBrand}>
              <div className={styles.logo}>
                <span className={styles.logoEmoji}>🦉</span>
                <span className={styles.logoText}>AksharSaathi</span>
              </div>
              <p>अक्षरसाथी - Your Reading Companion</p>
              <p>
                Empowering Indian children with dyslexia through gamified,
                NLP-powered learning.
              </p>
            </div>
            <div className={styles.footerLinks}>
              <h4>Platform</h4>
              <a href="#features">Features</a>
              <a href="#languages">Languages</a>
              <a href="#teachers">Teachers</a>
              <a href="/login">Dashboard</a>
            </div>
            <div className={styles.footerLinks}>
              <h4>Support</h4>
              <a href="/about">About Us</a>
              <a href="/privacy">Privacy Policy</a>
              <a href="/terms">Terms of Service</a>
              <a href="/contact">Contact</a>
            </div>
            <div className={styles.footerLinks}>
              <h4>For Teachers</h4>
              <a href="/register">Join as Teacher</a>
              <a href="/login">Teacher Login</a>
              <a href="/about">Our Mission</a>
            </div>
          </div>
          <div className={styles.footerBottom}>
            <p>
              © {new Date().getFullYear()} AksharSaathi. Made with ❤️ for
              India&apos;s children.
            </p>
          </div>
        </div>
      </footer>
    </main>
  );
}
