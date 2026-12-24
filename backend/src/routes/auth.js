
const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

const { users } = require('../data/mock');
const { requireAuth } = require('../middleware/auth');

const router = express.Router();

const JWT_SECRET = process.env.JWT_SECRET;
const JWT_EXPIRES_IN = process.env.JWT_EXPIRES_IN || '1h';

// Membuat token JWT
function buatToken(user) {
    return jwt.sign(
        {
            sub: user.id,
            nim: user.nim,
            nama: user.nama,
            role: user.role
        },
        JWT_SECRET,
        { expiresIn: JWT_EXPIRES_IN }
    );
}

// Register mahasiswa
router.post('/register', async (req, res) => {
    try {
        const { nim, nama, password } = req.body;

        if (!nim || !nama || !password) {
            return res.status(400).json({
                status: false,
                message: 'NIM, nama, dan password wajib diisi'
            });
        }

        if (password.length < 6) {
            return res.status(400).json({
                status: false,
                message: 'Password minimal 6 karakter'
            });
        }

        const sudahAda = users.find(user => user.nim === nim);

        if (sudahAda) {
            return res.status(409).json({
                status: false,
                message: 'NIM sudah terdaftar'
            });
        }

        const passwordHash = await bcrypt.hash(password, 10);

        const userBaru = {
            id: users.length ? Math.max(...users.map(u => u.id)) + 1 : 1,
            nim,
            nama,
            role: 'MAHASISWA',
            passwordHash
        };

        users.push(userBaru);

        const { passwordHash: _, ...userAman } = userBaru;

        return res.status(201).json({
            status: true,
            message: 'Registrasi berhasil',
            data: userAman
        });
    } catch (error) {
        return res.status(500).json({
            status: false,
            message: 'Terjadi kesalahan pada server'
        });
    }
});

// Login
router.post('/login', async (req, res) => {
    try {
        const { nim, password } = req.body;

        const user = users.find(item => item.nim === nim);

        if (!user || !await bcrypt.compare(password || '', user.passwordHash)) {
            return res.status(401).json({
                status: false,
                message: 'NIM atau password salah'
            });
        }

        const token = buatToken(user);
        const { passwordHash: _, ...userAman } = user;

        return res.status(200).json({
            status: true,
            message: 'Login berhasil',
            data: {
                token,
                user: userAman
            }
        });
    } catch (error) {
        return res.status(500).json({
            status: false,
            message: 'Terjadi kesalahan pada server'
        });
    }
});

// Profil pengguna yang sedang login
router.get('/me', requireAuth, (req, res) => {
    const user = users.find(item => item.id === req.user.sub);

    if (!user) {
        return res.status(404).json({
            status: false,
            message: 'Pengguna tidak ditemukan'
        });
    }

    const { passwordHash: _, ...userAman } = user;

    return res.status(200).json({
        status: true,
        data: userAman
    });
});

module.exports = router;
