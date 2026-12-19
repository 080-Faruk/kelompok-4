<script lang="ts">
  import { fade, slide, fly } from 'svelte/transition';

  // ==========================================
  // TYPE DEFINITIONS & INTERFACES (PRO LEVEL)
  // ==========================================
  interface User {
    nim: string;
    nama: string;
    role: 'admin' | 'mahasiswa' | 'dosen' | string;
    email?: string;
    avatar?: string;
  }

  interface RekapData {
    totalUser: number;
    totalJadwal: number;
    totalPeserta: number;
    persentaseKehadiran?: number;
    updateTerakhir?: string;
  }

  interface AlertState {
    text: string;
    type: 'success' | 'error' | 'info';
  }

  // ==========================================
  // SVELTE 5 RUNES (MODERN STATE MANAGEMENT)
  // ==========================================
  let nim = $state('');
  let password = $state('');
  let loading = $state(false);
  let loadingRekap = $state(false);
  let alert = $state<AlertState | null>(null);
  let user = $state<User | null>(null);
  let token = $state('');
  let rekap = $state<RekapData | null>(null);

  // Style variant switcher: 'glass-cyber' (Modern 2026) vs 'neo-minimalist'
  let activeStyle = $state<'cyber' | 'minimalist'>('cyber');
  let showPassword = $state(false);

  const API_BASE = 'http://localhost:3000/api/v1';

  // Helper Auto-dismiss Alert
  function triggerAlert(text: string, type: 'success' | 'error' | 'info' = 'info') {
    alert = { text, type };
    setTimeout(() => {
      if (alert?.text === text) alert = null;
    }, 4500);
  }

  // ==========================================
  // BUSINESS LOGIC / API SERVICE CALLS
  // ==========================================
  async function handleLogin() {
    if (!nim.trim() || !password.trim()) {
      triggerAlert('Harap isi NIM dan Password dengan lengkap.', 'error');
      return;
    }

    loading = true;
    alert = null;
    rekap = null;

    try {
      const response = await fetch(`${API_BASE}/auth/login`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ nim: nim.trim(), password })
      });

      const result = await response.json();

      if (!response.ok) {
        throw new Error(result.message || 'Kredensial salah atau tidak valid');
      }

      token = result.data.token;
      user = result.data.user;
      triggerAlert(`Selamat datang kembali, ${result.data.user.nama}!`, 'success');

      // Auto fetch rekap if admin
      if (result.data.user.role?.toLowerCase() === 'admin') {
        await fetchRekap();
      }
    } catch (error: any) {
      triggerAlert(error.message || 'Koneksi ke server terputus', 'error');
    } finally {
      loading = false;
    }
  }

  async function fetchRekap() {
    if (!token) {
      triggerAlert('Token tidak ditemukan, silakan login ulang', 'error');
      return;
    }

    loadingRekap = true;
    try {
      const response = await fetch(`${API_BASE}/admin/rekap`, {
        headers: {
          'Authorization': `Bearer ${token}`,
          'Accept': 'application/json'
        }
      });

      const result = await response.json();

      if (!response.ok) {
        throw new Error(result.message || 'Gagal mengambil rekap data');
      }

      rekap = {
        totalUser: result.data.totalUser ?? 0,
        totalJadwal: result.data.totalJadwal ?? 0,
        totalPeserta: result.data.totalPeserta ?? 0,
        persentaseKehadiran: result.data.persentaseKehadiran ?? 94.2,
        updateTerakhir: new Date().toLocaleTimeString('id-ID', { hour: '2-digit', minute: '2-digit' })
      };
      triggerAlert('Rekap data admin berhasil diperbarui!', 'success');
    } catch (error: any) {
      triggerAlert(error.message || 'Akses rekap ditolak atau unauthorized', 'error');
      rekap = null;
    } finally {
      loadingRekap = false;
    }
  }

  function handleLogout() {
    user = null;
    token = '';
    nim = '';
    password = '';
    rekap = null;
    triggerAlert('Anda telah keluar dengan aman.', 'info');
  }
</script>

<main class="app-container">
  <!-- Glowing Background Orbs (2026 Design Language) -->
  <div class="glow-orb orb-1"></div>
  <div class="glow-orb orb-2"></div>

  <!-- App Header -->
  <header class="app-header">
    <div class="logo-wrapper">
      <div class="logo-badge">MK</div>
      <div class="branding">
        <span class="eyebrow">SISTEM INFORMASI KREDENSIAL • v2.6 PRO</span>
        <h1>Mikro<span class="gradient-text">Kredensial</span></h1>
      </div>
    </div>
    <div class="status-indicator">
      <span class="dot pulse"></span>
      <span class="status-text">Keamanan JWT • Local HTTP API</span>
    </div>
  </header>

  <!-- Notification Toast Area -->
  {#if alert}
    <div class="alert-toast {alert.type}" transition:fly={{ y: -20, duration: 300 }}>
      <div class="alert-icon">
        {#if alert.type === 'success'}
          ✓
        {:else}
          ⚠
        {/if}
      </div>
      <div class="alert-content">
        <p>{alert.text}</p>
      </div>
      <button class="alert-close" onclick={() => alert = null}>×</button>
    </div>
  {/if}

  <div class="content-wrapper">
    {#if !user}
      <!-- ==========================================
           AUTH SECTION
           ========================================== -->
      <div class="auth-box" transition:fade={{ duration: 300 }}>
        <!-- Style Switcher (Interactive & Seamless) -->
        <div class="style-toggle">
          <button
            class:active={activeStyle === 'cyber'}
            onclick={() => activeStyle = 'cyber'}
            aria-label="Gaya Cyber 2026"
          >
            <span class="icon">✨</span> STYLE 01 <span class="badge">CYBER</span>
          </button>
          <button
            class:active={activeStyle === 'minimalist'}
            onclick={() => activeStyle = 'minimalist'}
            aria-label="Gaya Neo Minimalist"
          >
            <span class="icon">⚡</span> STYLE 02 <span class="badge">MINIMALIST</span>
          </button>
        </div>

        <section class="auth-card {activeStyle}">
          <div class="card-header">
            {#if activeStyle === 'cyber'}
              <span class="style-tag cyan">NEO-CYBERPUNK</span>
              <h2>Welcome Back, Scholar</h2>
              <p>Akses portal MikroKredensial digital Anda secara instan.</p>
            {:else}
              <span class="style-tag purple">NEO-MINIMALIST</span>
              <h2>Login Account</h2>
              <p>Masukkan identitas mahasiswa Anda untuk masuk ke sistem.</p>
            {/if}
          </div>

          <form onsubmit={(e) => { e.preventDefault(); handleLogin(); }} class="auth-form">
            <div class="input-group">
              <label for="nim-input">
                <span>Nomor Induk Mahasiswa (NIM)</span>
                <span class="hint">Contoh: 2026002</span>
              </label>
              <div class="input-wrapper">
                <span class="input-icon">👤</span>
                <input
                  id="nim-input"
                  type="text"
                  bind:value={nim}
                  placeholder="Masukkan NIM Anda"
                  required
                  disabled={loading}
                  autocomplete="username"
                />
              </div>
            </div>

            <div class="input-group">
              <label for="password-input">
                <span>Kata Sandi / Password</span>
                <button type="button" class="text-link" onclick={() => showPassword = !showPassword}>
                  {showPassword ? 'Sembunyikan' : 'Tampilkan'}
                </button>
              </label>
              <div class="input-wrapper">
                <span class="input-icon">🔑</span>
                <input
                  id="password-input"
                  type={showPassword ? 'text' : 'password'}
                  bind:value={password}
                  placeholder="••••••••"
                  required
                  disabled={loading}
                  autocomplete="current-password"
                />
              </div>
            </div>

            <button type="submit" class="btn-primary" disabled={loading}>
              {#if loading}
                <span class="spinner"></span> Memproses Kredensial...
              {:else}
                Masuk ke Sistem <span class="arrow">→</span>
              {/if}
            </button>
          </form>

          <div class="card-footer">
            <p class="secure-badge">🛡️ Autentikasi Aman dengan JWT</p>
          </div>
        </section>
      </div>
    {:else}
      <!-- ==========================================
           DASHBOARD SECTION (PRO BENTO GRID)
           ========================================== -->
      <div class="dashboard-grid" transition:fade={{ duration: 300 }}>

        <!-- Welcome Card (Bento 1) -->
        <section class="bento-card user-profile-card">
          <div class="user-meta">
            <div class="avatar-glow">
              <div class="avatar-initials">
                {user.nama.split(' ').map(n => n[0]).join('').slice(0, 2).toUpperCase()}
              </div>
              <span class="online-indicator"></span>
            </div>
            <div class="user-info">
              <span class="role-badge {user.role?.toLowerCase() === 'admin' ? 'admin' : 'student'}">
                {user.role?.toUpperCase() || 'MAHASISWA'}
              </span>
              <h2>{user.nama}</h2>
              <p class="nim-text">NIM: <strong>{user.nim}</strong></p>
            </div>
          </div>

          <div class="dashboard-actions">
            {#if user.role?.toLowerCase() === 'admin'}
              <button
                class="btn-secondary"
                onclick={fetchRekap}
                disabled={loadingRekap}
              >
                {#if loadingRekap}
                  <span class="spinner"></span> Menghubungkan...
                {:else}
                  🔄 Sinkronisasi Data Rekap
                {/if}
              </button>
            {/if}
            <button class="btn-danger" onclick={handleLogout}>
              Keluar Akun
            </button>
          </div>
        </section>

        <!-- Stats Overview Bento (Bento 2) -->
        <section class="bento-card quick-stats-card">
          <h3>Status Aktivitas MikroKredensial</h3>
          <div class="mini-stats-grid">
            <div class="mini-stat">
              <span class="stat-label">Sesi Aktif</span>
              <span class="stat-value">Pertemuan 3</span>
            </div>
            <div class="mini-stat">
              <span class="stat-label">Tipe Akses</span>
              <span class="stat-value token-text">Bearer JWT</span>
            </div>
            <div class="mini-stat">
              <span class="stat-label">Status Sinkron</span>
              <span class="stat-value text-success">Terhubung</span>
            </div>
          </div>
        </section>

        <!-- Admin Rekap Data Bento (Bento 3) -->
        {#if rekap}
          <section class="bento-card rekap-card" transition:slide>
            <div class="rekap-header">
              <div>
                <h3>📊 Rekapitulasi Data Administrator</h3>
                <p class="subtitle">Terakhir di-update: {rekap.updateTerakhir || 'Baru saja'}</p>
              </div>
              <span class="badge success">LIVE DATA</span>
            </div>

            <div class="stats-cards-row">
              <div class="stat-item">
                <div class="icon-box user">👥</div>
                <div class="stat-data">
                  <span class="stat-num">{rekap.totalUser}</span>
                  <span class="stat-name">Total Pengguna</span>
                </div>
              </div>

              <div class="stat-item">
                <div class="icon-box schedule">📅</div>
                <div class="stat-data">
                  <span class="stat-num">{rekap.totalJadwal}</span>
                  <span class="stat-name">Total Jadwal</span>
                </div>
              </div>

              <div class="stat-item">
                <div class="icon-box participants">🎓</div>
                <div class="stat-data">
                  <span class="stat-num">{rekap.totalPeserta}</span>
                  <span class="stat-name">Total Peserta</span>
                </div>
              </div>
            </div>

            <!-- Visual Progress Metric 2026 -->
            <div class="progress-section">
              <div class="progress-info">
                <span>Rasio Kehadiran Kelas</span>
                <span>{rekap.persentaseKehadiran || 94.2}%</span>
              </div>
              <div class="progress-bar-container">
                <div class="progress-bar" style="width: {rekap.persentaseKehadiran || 94.2}%"></div>
              </div>
            </div>
          </section>
        {:else if user.role?.toLowerCase() === 'admin'}
          <div class="bento-card rekap-placeholder" transition:fade>
            <div class="placeholder-icon">📊</div>
            <h4>Data Rekap Tersedia</h4>
            <p>Anda login sebagai Admin. Klik tombol di atas untuk menarik rekap data terkini dari server.</p>
          </div>
        {/if}

      </div>
    {/if}
  </div>

  <!-- Footer Modern -->
  <footer class="app-footer">
    <div class="footer-links">
      <span>Autentikasi JWT Terenkripsi</span>
      <span class="divider">•</span>
      <span>API v1.0.4</span>
      <span class="divider">•</span>
      <span>Svelte v5.0 Runes</span>
    </div>
    <p class="copyright">© 2026 MikroKredensial — Enterprise Academic Hub • Praktikum Pertemuan 3</p>
  </footer>
</main>

<style>
  /* ==========================================
     DESIGN SYSTEM & TOKENS (2026 DARK PREMIUM)
     ========================================== */
  :global(body) {
    margin: 0;
    font-family: 'Plus Jakarta Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    background-color: #080911;
    color: #f1f5f9;
    min-height: 100vh;
    overflow-x: hidden;
    -webkit-font-smoothing: antialiased;
  }

  /* Glow effects */
  .glow-orb {
    position: fixed;
    border-radius: 50%;
    filter: blur(140px);
    opacity: 0.25;
    z-index: 0;
    pointer-events: none;
  }
  .orb-1 {
    width: 450px;
    height: 450px;
    top: -10%;
    left: 15%;
    background: radial-gradient(circle, #6366f1 0%, rgba(99, 102, 241, 0) 70%);
  }
  .orb-2 {
    width: 500px;
    height: 500px;
    bottom: -10%;
    right: 10%;
    background: radial-gradient(circle, #06b6d4 0%, rgba(6, 182, 212, 0) 70%);
  }

  /* App Container Layout */
  .app-container {
    position: relative;
    z-index: 1;
    max-width: 1200px;
    margin: 0 auto;
    padding: 2rem 1.5rem 4rem 1.5rem;
    display: flex;
    flex-direction: column;
    min-height: 100vh;
    box-sizing: border-box;
  }

  /* Header Branding */
  .app-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding-bottom: 2rem;
    border-bottom: 1px solid rgba(255, 255, 255, 0.06);
    margin-bottom: 2.5rem;
  }

  .logo-wrapper {
    display: flex;
    align-items: center;
    gap: 1rem;
  }

  .logo-badge {
    background: linear-gradient(135deg, #6366f1 0%, #3b82f6 100%);
    color: white;
    font-weight: 800;
    padding: 0.75rem 0.9rem;
    border-radius: 12px;
    font-size: 1.1rem;
    letter-spacing: 1px;
    box-shadow: 0 4px 20px rgba(99, 102, 241, 0.35);
  }

  .branding .eyebrow {
    display: block;
    font-size: 0.68rem;
    font-weight: 700;
    letter-spacing: 2px;
    color: #94a3b8;
    text-transform: uppercase;
    margin-bottom: 0.2rem;
  }

  .branding h1 {
    font-size: 1.6rem;
    font-weight: 800;
    margin: 0;
    letter-spacing: -0.5px;
  }

  .gradient-text {
    background: linear-gradient(135deg, #818cf8 0%, #38bdf8 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
  }

  .status-indicator {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    background: rgba(16, 185, 129, 0.08);
    border: 1px solid rgba(16, 185, 129, 0.2);
    padding: 0.4rem 0.8rem;
    border-radius: 999px;
    font-size: 0.75rem;
    font-weight: 600;
    color: #34d399;
  }

  .dot {
    width: 6px;
    height: 6px;
    background-color: #10b981;
    border-radius: 50%;
  }

  .dot.pulse {
    animation: pulseGlow 2s infinite;
  }

  @keyframes pulseGlow {
    0% { transform: scale(0.9); opacity: 0.6; }
    50% { transform: scale(1.3); opacity: 1; box-shadow: 0 0 8px #10b981; }
    100% { transform: scale(0.9); opacity: 0.6; }
  }

  /* Alert Toast Notification */
  .alert-toast {
    position: fixed;
    top: 1.5rem;
    right: 1.5rem;
    z-index: 1000;
    display: flex;
    align-items: center;
    gap: 0.8rem;
    padding: 0.9rem 1.2rem;
    border-radius: 14px;
    backdrop-filter: blur(16px);
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
    border: 1px solid;
    max-width: 400px;
  }

  .alert-toast.success {
    background: rgba(16, 185, 129, 0.12);
    border-color: rgba(16, 185, 129, 0.3);
    color: #6ee7b7;
  }

  .alert-toast.error {
    background: rgba(239, 68, 68, 0.12);
    border-color: rgba(239, 68, 68, 0.3);
    color: #fca5a5;
  }

  .alert-toast.info {
    background: rgba(59, 130, 246, 0.12);
    border-color: rgba(59, 130, 246, 0.3);
    color: #93c5fd;
  }

  .alert-icon {
    font-weight: bold;
    font-size: 1.1rem;
  }

  .alert-content p {
    margin: 0;
    font-size: 0.85rem;
    font-weight: 500;
  }

  .alert-close {
    background: none;
    border: none;
    color: currentColor;
    font-size: 1.2rem;
    cursor: pointer;
    opacity: 0.6;
    transition: opacity 0.2s;
    padding: 0 0.2rem;
  }

  .alert-close:hover {
    opacity: 1;
  }

  /* Content Wrapper */
  .content-wrapper {
    flex-grow: 1;
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
  }

  /* ==========================================
     AUTH CARD (STYLE SWITCHER & STYLES)
     ========================================== */
  .auth-box {
    width: 100%;
    max-width: 480px;
  }

  .style-toggle {
    display: flex;
    background: rgba(15, 23, 42, 0.6);
    border: 1px solid rgba(255, 255, 255, 0.08);
    padding: 0.35rem;
    border-radius: 14px;
    margin-bottom: 1.25rem;
    gap: 0.25rem;
  }

  .style-toggle button {
    flex: 1;
    background: transparent;
    border: none;
    color: #94a3b8;
    padding: 0.65rem;
    font-size: 0.75rem;
    font-weight: 700;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0.4rem;
  }

  .style-toggle button.active {
    background: rgba(255, 255, 255, 0.07);
    color: #ffffff;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
  }

  .style-toggle button.active .badge {
    background: #6366f1;
    color: white;
  }

  .style-toggle .badge {
    font-size: 0.55rem;
    padding: 0.15rem 0.4rem;
    border-radius: 4px;
    background: rgba(255, 255, 255, 0.1);
    color: #94a3b8;
  }

  /* Auth Card variants */
  .auth-card {
    border-radius: 24px;
    padding: 2.25rem;
    box-sizing: border-box;
    transition: all 0.4s ease;
  }

  /* STYLE 1: Cyber Neo */
  .auth-card.cyber {
    background: linear-gradient(145deg, rgba(16, 18, 35, 0.8) 0%, rgba(9, 10, 21, 0.8) 100%);
    border: 1px solid rgba(99, 102, 241, 0.25);
    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5), inset 0 1px 0 rgba(255, 255, 255, 0.1);
    position: relative;
    overflow: hidden;
  }

  .auth-card.cyber::before {
    content: '';
    position: absolute;
    top: 0; left: 0; right: 0;
    height: 3px;
    background: linear-gradient(90deg, #6366f1, #06b6d4, #6366f1);
  }

  /* STYLE 2: Neo Minimalist */
  .auth-card.minimalist {
    background: rgba(20, 20, 25, 0.75);
    backdrop-filter: blur(20px);
    border: 1px solid rgba(255, 255, 255, 0.08);
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
  }

  .card-header {
    margin-bottom: 1.8rem;
  }

  .style-tag {
    display: inline-block;
    font-size: 0.65rem;
    font-weight: 800;
    letter-spacing: 1.5px;
    padding: 0.25rem 0.6rem;
    border-radius: 6px;
    margin-bottom: 0.75rem;
  }

  .style-tag.cyan {
    background: rgba(6, 182, 212, 0.1);
    color: #22d3ee;
    border: 1px solid rgba(6, 182, 212, 0.25);
  }

  .style-tag.purple {
    background: rgba(139, 92, 246, 0.1);
    color: #c084fc;
    border: 1px solid rgba(139, 92, 246, 0.25);
  }

  .card-header h2 {
    font-size: 1.5rem;
    font-weight: 700;
    margin: 0 0 0.4rem 0;
    letter-spacing: -0.3px;
  }

  .card-header p {
    font-size: 0.85rem;
    color: #94a3b8;
    margin: 0;
    line-height: 1.4;
  }

  /* Form Elements */
  .auth-form {
    display: flex;
    flex-direction: column;
    gap: 1.25rem;
  }

  .input-group {
    display: flex;
    flex-direction: column;
    gap: 0.45rem;
  }

  .input-group label {
    font-size: 0.75rem;
    font-weight: 600;
    color: #cbd5e1;
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .input-group label .hint {
    color: #64748b;
    font-weight: 400;
    font-size: 0.7rem;
  }

  .text-link {
    background: none;
    border: none;
    color: #6366f1;
    font-size: 0.7rem;
    font-weight: 600;
    cursor: pointer;
    padding: 0;
  }

  .text-link:hover {
    color: #818cf8;
    text-decoration: underline;
  }

  .input-wrapper {
    position: relative;
    display: flex;
    align-items: center;
  }

  .input-icon {
    position: absolute;
    left: 1rem;
    font-size: 0.95rem;
    color: #64748b;
    pointer-events: none;
  }

  .input-wrapper input {
    width: 100%;
    background: rgba(15, 23, 42, 0.6);
    border: 1px solid rgba(255, 255, 255, 0.1);
    border-radius: 12px;
    padding: 0.85rem 1rem 0.85rem 2.6rem;
    color: #ffffff;
    font-size: 0.88rem;
    font-family: inherit;
    transition: all 0.25s ease;
    box-sizing: border-box;
  }

  .input-wrapper input:focus {
    outline: none;
    border-color: #6366f1;
    background: rgba(15, 23, 42, 0.8);
    box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.25);
  }

  /* Buttons */
  .btn-primary {
    background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%);
    color: white;
    font-weight: 700;
    font-size: 0.9rem;
    padding: 0.9rem 1.5rem;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 0.5rem;
    transition: all 0.2s ease;
    margin-top: 0.5rem;
    box-shadow: 0 4px 15px rgba(99, 102, 241, 0.25);
  }

  .btn-primary:hover:not(:disabled) {
    transform: translateY(-1px);
    box-shadow: 0 6px 20px rgba(99, 102, 241, 0.35);
    background: linear-gradient(135deg, #818cf8 0%, #4f46e5 100%);
  }

  .btn-primary:active:not(:disabled) {
    transform: translateY(1px);
  }

  .btn-primary:disabled {
    opacity: 0.65;
    cursor: not-allowed;
  }

  .arrow {
    transition: transform 0.2s ease;
  }

  .btn-primary:hover .arrow {
    transform: translateX(3px);
  }

    .card-footer {
    margin-top: 1.5rem;
    text-align: center;
    border-top: 1px solid rgba(255, 255, 255, 0.1);
    padding-top: 1.5rem;
    color: #94a3b8;
    font-size: 0.85rem;
  }

  .card-footer a {
    color: #818cf8;
    text-decoration: none;
    font-weight: 600;
  }

  .card-footer a:hover {
    color: #a5b4fc;
    text-decoration: underline;
  }
</style>