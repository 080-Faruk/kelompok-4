
const express = require('express');
const { requireAuth, requireRole } = require('../middleware/auth');

const router = express.Router();

// Hanya pengguna dengan role ADMIN yang boleh mengakses
router.get('/rekap', requireAuth, requireRole('ADMIN'), (req, res) => {
    res.status(200).json({
        status: true,
        message: 'Berhasil mengakses rekap admin',
        data: {
            totalUser: 2,
            totalJadwal: 1,
            totalPeserta: 1
        }
    });
});

module.exports = router;
