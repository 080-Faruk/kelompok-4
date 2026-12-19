
const express = require('express');
const { jadwal } = require('../data/mock');

const router = express.Router();

// Menampilkan semua jadwal
router.get('/', (req, res) => {
    res.status(200).json({
        status: true,
        message: 'Data jadwal berhasil diambil',
        data: jadwal
    });
});

// Menampilkan jadwal berdasarkan ID
router.get('/:id', (req, res) => {
    const data = jadwal.find(item => item.id === Number(req.params.id));

    if (!data) {
        return res.status(404).json({
            status: false,
            message: 'Jadwal tidak ditemukan'
        });
    }

    res.status(200).json({
        status: true,
        data
    });
});

module.exports = router;
