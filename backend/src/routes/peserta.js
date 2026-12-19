
const express = require('express');
const { peserta } = require('../data/mock');

const router = express.Router();

// Menampilkan semua peserta
router.get('/', (req, res) => {
    res.status(200).json({
        status: true,
        message: 'Data peserta berhasil diambil',
        data: peserta
    });
});

// Menampilkan peserta berdasarkan ID
router.get('/:id', (req, res) => {
    const data = peserta.find(item => item.id === Number(req.params.id));

    if (!data) {
        return res.status(404).json({
            status: false,
            message: 'Peserta tidak ditemukan'
        });
    }

    res.status(200).json({
        status: true,
        data
    });
});

module.exports = router;
