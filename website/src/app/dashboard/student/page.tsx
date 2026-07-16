"use client";

import { useState, useEffect } from "react";
import { useRouter } from "next/navigation";

interface Card {
  id: string;
  type: "sound" | "match";
  content: string;
  pairId: string;
  playedSound?: string;
}

const SOUND_MATCH_CARDS: Card[] = [
  { id: "s1", type: "sound", content: "अ (a) 🔊", pairId: "m1" },
  { id: "s2", type: "sound", content: "आ (aa) 🔊", pairId: "m2" },
  { id: "s3", type: "sound", content: "इ (i) 🔊", pairId: "m3" },
  { id: "s4", type: "sound", content: "क (ka) 🔊", pairId: "m4" },
  { id: "s5", type: "sound", content: "म (ma) 🔊", pairId: "m5" },
  { id: "m1", type: "match", content: "Anar (Pomegranate) 🍎", pairId: "s1" },
  { id: "m2", type: "match", content: "Aam (Mango) 🥭", pairId: "s2" },
  { id: "m3", type: "match", content: "Imli (Tamarind) 🍇", pairId: "s3" },
  { id: "m4", type: "match", content: "Kamal (Lotus) 🌸", pairId: "s4" },
  { id: "m5", type: "match", content: "Machhli (Fish) 🐟", pairId: "s5" },
];

export default function StudentDashboard() {
  const router = useRouter();

  // Student Profile states
  const [profile, setProfile] = useState({ name: "Champion", age: "8", grade: "3rd", preferredLang: "Hindi" });
  const [assignedTeacher, setAssignedTeacher] = useState<any>(null);

  // Gamification states
  const [xp, setXp] = useState(1250);
  const [coins, setCoins] = useState(120);
  const [level, setLevel] = useState(5);
  const [streak, setStreak] = useState(7);
  const [equippedHat, setEquippedHat] = useState<string | null>(null);

  // UI Modals / Popups
  const [activeLevelNode, setActiveLevelNode] = useState<number | null>(null);
  const [isGameOpen, setIsGameOpen] = useState(false);
  const [isShopOpen, setIsShopOpen] = useState(false);
  const [isTeacherModalOpen, setIsTeacherModalOpen] = useState(false);

  // Card Matching Game States
  const [shuffledCards, setShuffledCards] = useState<Card[]>([]);
  const [selectedCardId, setSelectedCardId] = useState<string | null>(null);
  const [matchedIds, setMatchedIds] = useState<string[]>([]);
  const [gameFeedback, setGameFeedback] = useState("");
  const [questProgress, setQuestProgress] = useState(0);

  // Load profile and assigned teacher from local storage
  useEffect(() => {
    const savedProfile = localStorage.getItem("studentProfile");
    if (savedProfile) {
      setProfile(JSON.parse(savedProfile));
    }
    const savedTeacher = localStorage.getItem("assignedTeacher");
    if (savedTeacher) {
      setAssignedTeacher(JSON.parse(savedTeacher));
    } else {
      // Default fallback teacher
      setAssignedTeacher({
        name: "Ms. Priya Sharma",
        avatar: "👩‍🏫",
        spec: "Dyslexia Support & Cognitive Reading",
        languages: ["Hindi", "English"],
        rating: "4.9★",
      });
    }
  }, []);

  // Initialize and Shuffle Game Cards
  const startPhonicsGame = () => {
    const shuffled = [...SOUND_MATCH_CARDS].sort(() => Math.random() - 0.5);
    setShuffledCards(shuffled);
    setSelectedCardId(null);
    setMatchedIds([]);
    setGameFeedback("Select a letter sound card, then find its matching word picture!");
    setIsGameOpen(true);
    setActiveLevelNode(null);
  };

  const handleCardClick = (card: Card) => {
    if (matchedIds.includes(card.id)) return;

    if (!selectedCardId) {
      setSelectedCardId(card.id);
      setGameFeedback(card.type === "sound" ? "Find the matching word!" : "Find the matching sound!");
      return;
    }

    if (selectedCardId === card.id) {
      setSelectedCardId(null);
      return;
    }

    const firstCard = shuffledCards.find((c) => c.id === selectedCardId)!;

    // Check match
    if (firstCard.pairId === card.id || card.pairId === firstCard.id) {
      setMatchedIds((prev) => [...prev, firstCard.id, card.id]);
      setSelectedCardId(null);
      setGameFeedback("Correct Match! 🎉");

      // Check if game won
      if (matchedIds.length + 2 === shuffledCards.length) {
        setGameFeedback("Victory! All sounds matched!");
        setTimeout(() => {
          setXp((prev) => prev + 50);
          setCoins((prev) => prev + 15);
          setQuestProgress(100);
          setIsGameOpen(false);
          alert("Level Cleared! You earned +50 XP and +15 Coins!");
        }, 1500);
      }
    } else {
      setGameFeedback("Oops! Try another pair.");
      setSelectedCardId(null);
    }
  };

  const buyAvatarHat = (hat: string, cost: number) => {
    if (coins < cost) {
      alert("Not enough coins! Practice more lessons to earn coins.");
      return;
    }
    setCoins((prev) => prev - cost);
    setEquippedHat(hat);
    alert(`Purchased and equipped ${hat}! Your Owl mascot looks awesome!`);
  };

  const handleLogout = () => {
    localStorage.removeItem("assignedTeacher");
    localStorage.removeItem("studentProfile");
    router.push("/login");
  };

  return (
    <div style={{ background: "var(--gradient-bg)", minHeight: "100vh", paddingBottom: "100px" }}>
      {/* GAMIFIED NAVIGATION BAR */}
      <nav style={{
        background: "rgba(255, 255, 255, 0.8)",
        backdropFilter: "blur(10px)",
        borderBottom: "2px solid rgba(0, 0, 0, 0.05)",
        position: "sticky",
        top: 0,
        zIndex: 50,
        padding: "10px 20px"
      }}>
        <div className="container" style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
          
          <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
            <span style={{ fontSize: "2rem" }}>🦉</span>
            <span style={{ fontFamily: "var(--font-display)", fontWeight: "bold", fontSize: "1.4rem", color: "var(--color-primary-dark)" }}>
              AksharSaathi
            </span>
          </div>

          {/* Gamified stats badges */}
          <div style={{ display: "flex", gap: "15px", alignItems: "center" }}>
            
            <div style={{ display: "flex", alignItems: "center", gap: "6px", background: "white", padding: "5px 12px", borderRadius: "12px", border: "2px solid #E2E8F0" }}>
              <span style={{ fontSize: "1.2rem" }}>🏆</span>
              <span style={{ fontSize: "var(--text-sm)", fontWeight: "bold", color: "var(--color-purple)" }}>Lv. {level}</span>
            </div>

            <div style={{ display: "flex", alignItems: "center", gap: "6px", background: "white", padding: "5px 12px", borderRadius: "12px", border: "2px solid #E2E8F0" }}>
              <span style={{ fontSize: "1.2rem" }}>⭐</span>
              <span style={{ fontSize: "var(--text-sm)", fontWeight: "bold", color: "var(--color-accent-dark)" }}>{xp} XP</span>
            </div>

            <div style={{ display: "flex", alignItems: "center", gap: "6px", background: "white", padding: "5px 12px", borderRadius: "12px", border: "2px solid #E2E8F0" }}>
              <span style={{ fontSize: "1.2rem" }}>🪙</span>
              <span style={{ fontSize: "var(--text-sm)", fontWeight: "bold", color: "#FF8C42" }}>{coins}</span>
            </div>

            <div style={{ display: "flex", alignItems: "center", gap: "6px", background: "white", padding: "5px 12px", borderRadius: "12px", border: "2px solid #E2E8F0" }}>
              <span style={{ fontSize: "1.2rem" }}>🔥</span>
              <span style={{ fontSize: "var(--text-sm)", fontWeight: "bold", color: "#FF4B4B" }}>{streak}</span>
            </div>

            <div style={{ display: "flex", alignItems: "center", gap: "10px", marginLeft: "15px" }}>
              <div 
                onClick={() => setIsTeacherModalOpen(true)}
                style={{ cursor: "pointer", display: "flex", alignItems: "center", gap: "5px", background: "var(--color-primary-alpha-10)", padding: "5px 10px", borderRadius: "10px" }}
              >
                <span>👩‍🏫</span>
                <span style={{ fontSize: "var(--text-xs)", fontWeight: "bold", color: "var(--color-primary-dark)" }}>My Teacher</span>
              </div>
              <button onClick={handleLogout} className="btn btn-sm btn-secondary">Logout</button>
            </div>
            
          </div>
        </div>
      </nav>

      {/* DASHBOARD GRID CONTENT */}
      <div className="container" style={{ display: "grid", gridTemplateColumns: "1fr 340px", gap: "30px", marginTop: "30px" }}>
        
        {/* LEFT COLUMN: STORY QUEST MAP */}
        <div>
          <div className="card-glass" style={{ marginBottom: "30px", background: "rgba(255, 255, 255, 0.5)" }}>
            <h2 style={{ fontSize: "1.8rem", color: "var(--color-primary-dark)", marginBottom: "5px" }}>
              Adventure Path 🗺️
            </h2>
            <p style={{ color: "var(--color-text-secondary)" }}>
              Tap on active nodes to play phonics games and earn rewards!
            </p>

            {/* DUOLINGO MAP PATH */}
            <div style={{
              display: "flex",
              flexDirection: "column",
              alignItems: "center",
              gap: "25px",
              padding: "40px 0",
              position: "relative"
            }}>
              
              {/* Connector Path Line */}
              <div style={{
                position: "absolute",
                top: "70px",
                bottom: "70px",
                width: "6px",
                background: "rgba(0,0,0,0.1)",
                zIndex: 0
              }}></div>

              {/* Node 1: Meet the Vowels */}
              <div style={{ position: "relative", zIndex: 1, transform: "translateX(-40px)" }}>
                <button 
                  onClick={() => setActiveLevelNode(1)}
                  style={{
                    width: "70px",
                    height: "70px",
                    borderRadius: "50%",
                    backgroundColor: "var(--color-primary)",
                    border: "4px solid white",
                    color: "white",
                    fontSize: "1.8rem",
                    boxShadow: "0 6px 0 var(--color-primary-dark)"
                  }}
                >
                  📖
                </button>
                <div style={{ textAlign: "center", marginTop: "5px", fontWeight: "bold", fontSize: "0.8rem" }}>Meet the Vowels</div>
              </div>

              {/* Node 2: Consonant Crew */}
              <div style={{ position: "relative", zIndex: 1, transform: "translateX(40px)" }}>
                <button 
                  onClick={() => setActiveLevelNode(2)}
                  style={{
                    width: "70px",
                    height: "70px",
                    borderRadius: "50%",
                    backgroundColor: "var(--color-primary)",
                    border: "4px solid white",
                    color: "white",
                    fontSize: "1.8rem",
                    boxShadow: "0 6px 0 var(--color-primary-dark)"
                  }}
                >
                  🔤
                </button>
                <div style={{ textAlign: "center", marginTop: "5px", fontWeight: "bold", fontSize: "0.8rem" }}>Consonant Crew</div>
              </div>

              {/* Node 3: Matra Magic (ACTIVE/PULSING) */}
              <div style={{ position: "relative", zIndex: 1, transform: "translateX(-20px)" }} className="animate-pulse-ring">
                <button 
                  onClick={() => setActiveLevelNode(3)}
                  style={{
                    width: "80px",
                    height: "80px",
                    borderRadius: "50%",
                    backgroundColor: "var(--color-accent)",
                    border: "4px solid white",
                    color: "white",
                    fontSize: "2.2rem",
                    boxShadow: "0 8px 0 var(--color-accent-dark)",
                    cursor: "pointer"
                  }}
                >
                  ⚡
                </button>
                <div style={{ textAlign: "center", marginTop: "5px", fontWeight: "extrabold", fontSize: "0.9rem", color: "var(--color-accent-dark)" }}>Matra Magic</div>
              </div>

              {/* Node 4: Word Blends (LOCKED) */}
              <div style={{ position: "relative", zIndex: 1, transform: "translateX(30px)" }}>
                <button 
                  disabled
                  style={{
                    width: "70px",
                    height: "70px",
                    borderRadius: "50%",
                    backgroundColor: "#CBD5E1",
                    border: "4px solid white",
                    color: "#94A3B8",
                    fontSize: "1.6rem",
                    boxShadow: "0 6px 0 #94A3B8",
                    cursor: "not-allowed"
                  }}
                >
                  🔒
                </button>
                <div style={{ textAlign: "center", marginTop: "5px", fontWeight: "bold", fontSize: "0.8rem", color: "#94A3B8" }}>Word Blends</div>
              </div>

              {/* Node 5: Story Time (LOCKED) */}
              <div style={{ position: "relative", zIndex: 1, transform: "translateX(-30px)" }}>
                <button 
                  disabled
                  style={{
                    width: "70px",
                    height: "70px",
                    borderRadius: "50%",
                    backgroundColor: "#CBD5E1",
                    border: "4px solid white",
                    color: "#94A3B8",
                    fontSize: "1.6rem",
                    boxShadow: "0 6px 0 #94A3B8",
                    cursor: "not-allowed"
                  }}
                >
                  🔒
                </button>
                <div style={{ textAlign: "center", marginTop: "5px", fontWeight: "bold", fontSize: "0.8rem", color: "#94A3B8" }}>Story Time</div>
              </div>

            </div>

            {/* LEVEL SELECT POPUP DETAILS */}
            {activeLevelNode && (
              <div style={{
                background: "white",
                border: "2px solid #E2E8F0",
                borderRadius: "16px",
                padding: "20px",
                marginTop: "20px",
                display: "flex",
                justifyContent: "space-between",
                alignItems: "center"
              }}>
                <div>
                  <h3 style={{ fontSize: "1.2rem", color: "var(--color-text-primary)" }}>
                    {activeLevelNode === 1 && "Level 1: Meet the Vowels (Completed ✅)"}
                    {activeLevelNode === 2 && "Level 2: Consonant Crew (Completed ✅)"}
                    {activeLevelNode === 3 && "Level 3: Matra Magic (Active ⚡)"}
                  </h3>
                  <p style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)" }}>
                    {activeLevelNode === 1 && "Master basic sound-letter mapping for core vowels."}
                    {activeLevelNode === 2 && "Practice blending and recognizing core consonants."}
                    {activeLevelNode === 3 && "Master Devanagari Matra accent marks and vowel sound modifiers."}
                  </p>
                  <div style={{ marginTop: "10px", fontSize: "var(--text-xs)", display: "flex", gap: "10px" }}>
                    <span>⭐ <strong>+50 XP</strong></span>
                    <span>🪙 <strong>+15 Coins</strong></span>
                  </div>
                </div>
                <button 
                  onClick={startPhonicsGame}
                  className="btn btn-primary"
                >
                  Start Game →
                </button>
              </div>
            )}

          </div>
        </div>

        {/* RIGHT COLUMN: SIDEBAR WIDGETS */}
        <div style={{ display: "flex", flexDirection: "column", gap: "30px" }}>
          
          {/* MASCOT OWL PANEL WITH SHOP TRIGGERS */}
          <div className="card-glass" style={{ textAlign: "center", position: "relative" }}>
            <div style={{ fontSize: "5rem", position: "relative", display: "inline-block" }}>
              🦉
              {equippedHat && (
                <span style={{
                  position: "absolute",
                  top: "-25px",
                  left: "15px",
                  fontSize: "3rem"
                }}>
                  {equippedHat === "wizard" && "🧙"}
                  {equippedHat === "detective" && "🕵️"}
                  {equippedHat === "sunglasses" && "😎"}
                </span>
              )}
            </div>
            <h3 style={{ fontSize: "1.2rem", marginTop: "10px", color: "var(--color-text-primary)" }}>
              Akshar the Owl
            </h3>
            <p style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", marginBottom: "15px" }}>
              My learning companion
            </p>
            <button 
              onClick={() => setIsShopOpen(true)}
              className="btn btn-accent btn-sm"
              style={{ width: "100%" }}
            >
              🛍️ Accessory Shop
            </button>
          </div>

          {/* WEEKLY LEADERBOARD */}
          <div className="card-glass">
            <h3 style={{ fontSize: "1.1rem", marginBottom: "15px", color: "var(--color-purple)" }}>
              Leaderboard Rank 🏆
            </h3>
            
            <div style={{ display: "flex", flexDirection: "column", gap: "12px" }}>
              
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "6px 0" }}>
                <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
                  <span style={{ fontWeight: "bold", width: "20px" }}>1st</span>
                  <span>⚡ Pikachu</span>
                </div>
                <span style={{ fontWeight: "bold" }}>2,450 XP</span>
              </div>

              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "6px 0" }}>
                <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
                  <span style={{ fontWeight: "bold", width: "20px" }}>2nd</span>
                  <span>🔥 Charmander</span>
                </div>
                <span style={{ fontWeight: "bold" }}>1,800 XP</span>
              </div>

              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "6px 0" }}>
                <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
                  <span style={{ fontWeight: "bold", width: "20px" }}>3rd</span>
                  <span>💧 Squirtle</span>
                </div>
                <span style={{ fontWeight: "bold" }}>1,420 XP</span>
              </div>

              <div style={{
                display: "flex",
                justifyContent: "space-between",
                alignItems: "center",
                background: "var(--color-primary-alpha-10)",
                padding: "8px 12px",
                borderRadius: "10px",
                border: "1px solid var(--color-primary-alpha-20)"
              }}>
                <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
                  <span style={{ fontWeight: "bold", width: "20px", color: "var(--color-primary-dark)" }}>4th</span>
                  <span style={{ fontWeight: "bold" }}>{profile.name} (You)</span>
                </div>
                <span style={{ fontWeight: "extrabold", color: "var(--color-primary-dark)" }}>{xp} XP</span>
              </div>

            </div>
          </div>

          {/* ACTIVE QUESTS */}
          <div className="card-glass">
            <h3 style={{ fontSize: "1.1rem", marginBottom: "15px", color: "var(--color-accent-dark)" }}>
              Active Quests 🗺️
            </h3>

            <div style={{ display: "flex", flexDirection: "column", gap: "15px" }}>
              <div>
                <div style={{ display: "flex", justifyContent: "space-between", fontSize: "var(--text-xs)", marginBottom: "4px" }}>
                  <span>Phonics Game Challenger</span>
                  <span>{questProgress === 100 ? "1/1" : "0/1"}</span>
                </div>
                <div style={{ background: "#E2E8F0", height: "8px", borderRadius: "99px", overflow: "hidden" }}>
                  <div style={{ background: "var(--gradient-sunset)", width: `${questProgress}%`, height: "100%" }}></div>
                </div>
                <span style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)", marginTop: "2px", display: "inline-block" }}>
                  Reward: +20 XP • +5 Coins
                </span>
              </div>

              <div>
                <div style={{ display: "flex", justifyContent: "space-between", fontSize: "var(--text-xs)", marginBottom: "4px" }}>
                  <span>Streak Master (Weekly)</span>
                  <span>7/7 Days</span>
                </div>
                <div style={{ background: "#E2E8F0", height: "8px", borderRadius: "99px", overflow: "hidden" }}>
                  <div style={{ background: "var(--gradient-primary)", width: "100%", height: "100%" }}></div>
                </div>
                <span style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)", marginTop: "2px", display: "inline-block" }}>
                  Reward: +100 XP (Claimed! ✅)
                </span>
              </div>
            </div>
          </div>

        </div>

      </div>

      {/* AVATAR ACCESSORY SHOP MODAL */}
      {isShopOpen && (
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
          <div className="card-glass" style={{ maxWidth: "480px", width: "100%", background: "white" }}>
            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: "20px" }}>
              <h2 style={{ fontSize: "1.4rem", color: "var(--color-primary-dark)" }}>Owl Accessory Shop</h2>
              <button 
                onClick={() => setIsShopOpen(false)}
                style={{ background: "none", fontSize: "1.5rem", fontWeight: "bold" }}
              >
                ✕
              </button>
            </div>
            
            <div style={{ display: "flex", justifyContent: "space-between", background: "var(--color-bg-secondary)", padding: "10px", borderRadius: "10px", marginBottom: "20px" }}>
              <span>Your Coins balance:</span>
              <strong>🪙 {coins} Coins</strong>
            </div>

            <div style={{ display: "flex", flexDirection: "column", gap: "15px" }}>
              
              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "10px", border: "1px solid #E2E8F0", borderRadius: "12px" }}>
                <div style={{ display: "flex", alignItems: "center", gap: "15px" }}>
                  <span style={{ fontSize: "2.5rem" }}>🧙</span>
                  <div>
                    <h4 style={{ color: "var(--color-text-primary)" }}>Wizard Hat</h4>
                    <span style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)" }}>Channel magic reading powers</span>
                  </div>
                </div>
                <button 
                  onClick={() => buyAvatarHat("wizard", 50)}
                  className="btn btn-primary btn-sm"
                >
                  Buy: 50 🪙
                </button>
              </div>

              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "10px", border: "1px solid #E2E8F0", borderRadius: "12px" }}>
                <div style={{ display: "flex", alignItems: "center", gap: "15px" }}>
                  <span style={{ fontSize: "2.5rem" }}>😎</span>
                  <div>
                    <h4 style={{ color: "var(--color-text-primary)" }}>Cool Sunglasses</h4>
                    <span style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)" }}>Super slick reading champion</span>
                  </div>
                </div>
                <button 
                  onClick={() => buyAvatarHat("sunglasses", 80)}
                  className="btn btn-primary btn-sm"
                >
                  Buy: 80 🪙
                </button>
              </div>

              <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "10px", border: "1px solid #E2E8F0", borderRadius: "12px" }}>
                <div style={{ display: "flex", alignItems: "center", gap: "15px" }}>
                  <span style={{ fontSize: "2.5rem" }}>🕵️</span>
                  <div>
                    <h4 style={{ color: "var(--color-text-primary)" }}>Detective Cap</h4>
                    <span style={{ fontSize: "var(--text-xs)", color: "var(--color-text-secondary)" }}>Solve sound puzzles easily</span>
                  </div>
                </div>
                <button 
                  onClick={() => buyAvatarHat("detective", 100)}
                  className="btn btn-primary btn-sm"
                >
                  Buy: 100 🪙
                </button>
              </div>

            </div>
          </div>
        </div>
      )}

      {/* MY TEACHER DETAILS MODAL */}
      {isTeacherModalOpen && assignedTeacher && (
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
          <div className="card-glass" style={{ maxWidth: "440px", width: "100%", background: "white", padding: "25px" }}>
            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: "20px" }}>
              <h2 style={{ fontSize: "1.4rem", color: "var(--color-primary-dark)" }}>AI Assigned Teacher</h2>
              <button 
                onClick={() => setIsTeacherModalOpen(false)}
                style={{ background: "none", fontSize: "1.5rem", fontWeight: "bold" }}
              >
                ✕
              </button>
            </div>

            <div style={{ display: "flex", alignItems: "center", gap: "20px", marginBottom: "20px" }}>
              <span style={{ fontSize: "3.5rem", background: "var(--color-bg-secondary)", padding: "10px", borderRadius: "15px" }}>
                {assignedTeacher.avatar}
              </span>
              <div>
                <h3 style={{ fontSize: "1.2rem", color: "var(--color-text-primary)" }}>{assignedTeacher.name}</h3>
                <span className="badge badge-success">Online & Scheduled</span>
              </div>
            </div>

            <div style={{ fontSize: "var(--text-sm)", color: "var(--color-text-secondary)", display: "flex", flexDirection: "column", gap: "10px", marginBottom: "25px" }}>
              <div><strong>Specialization:</strong> {assignedTeacher.spec}</div>
              <div><strong>Languages:</strong> {assignedTeacher.languages.join(" & ")}</div>
              <div><strong>Rating:</strong> {assignedTeacher.rating} (Dyslexia-assistive Specialist)</div>
            </div>

            <button 
              onClick={() => {
                alert(`Starting video session with ${assignedTeacher.name}... Connecting...`);
                setIsTeacherModalOpen(false);
              }}
              className="btn btn-primary"
              style={{ width: "100%" }}
            >
              🎥 Join 1-on-1 Lesson Room
            </button>
          </div>
        </div>
      )}

      {/* PHONICS MINI-GAME MODAL */}
      {isGameOpen && (
        <div style={{
          position: "fixed",
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          background: "rgba(0,0,0,0.6)",
          display: "flex",
          alignItems: "center",
          justifyContent: "center",
          zIndex: 100,
          padding: "20px"
        }}>
          <div className="card-glass" style={{ maxWidth: "600px", width: "100%", background: "white", padding: "30px" }}>
            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: "15px" }}>
              <h2 style={{ fontSize: "1.5rem", color: "var(--color-primary-dark)" }}>Phonics Sound Match! 🔤</h2>
              <button 
                onClick={() => setIsGameOpen(false)}
                style={{ background: "none", fontSize: "1.5rem", fontWeight: "bold" }}
              >
                ✕
              </button>
            </div>

            <div style={{
              background: "var(--color-bg-secondary)",
              padding: "10px 15px",
              borderRadius: "10px",
              fontSize: "var(--text-sm)",
              color: "var(--color-text-primary)",
              fontWeight: "bold",
              marginBottom: "20px",
              textAlign: "center"
            }}>
              {gameFeedback}
            </div>

            {/* Game Grid */}
            <div style={{
              display: "grid",
              gridTemplateColumns: "repeat(2, 1fr)",
              gap: "12px",
              maxHeight: "350px",
              overflowY: "auto",
              padding: "10px"
            }}>
              {shuffledCards.map((card) => {
                const isSelected = selectedCardId === card.id;
                const isMatched = matchedIds.includes(card.id);

                return (
                  <button
                    key={card.id}
                    onClick={() => handleCardClick(card)}
                    disabled={isMatched}
                    style={{
                      padding: "18px 10px",
                      borderRadius: "12px",
                      fontSize: "1.1rem",
                      fontWeight: "bold",
                      cursor: isMatched ? "not-allowed" : "pointer",
                      border: isSelected 
                        ? "3px solid var(--color-primary)" 
                        : isMatched 
                          ? "2px solid var(--color-success)" 
                          : "2px solid #E2E8F0",
                      backgroundColor: isMatched 
                        ? "rgba(46, 204, 113, 0.15)" 
                        : isSelected 
                          ? "var(--color-primary-alpha-10)" 
                          : "white",
                      color: isMatched 
                        ? "var(--color-success)" 
                        : "var(--color-text-primary)",
                      boxShadow: isMatched ? "none" : "0 4px 0 #E2E8F0",
                      transform: isSelected ? "translateY(2px)" : "none",
                      transition: "all 0.1s ease"
                    }}
                  >
                    {isMatched ? "✅ Matched" : card.content}
                  </button>
                );
              })}
            </div>
          </div>
        </div>
      )}

    </div>
  );
}
