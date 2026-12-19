
const express = require('express');
const cors = require('cors');

const routes = require('./routes');

const app = express();

app.use(cors());
app.use(express.json());

// Endpoint utama
app.get('/', (req, res) => {
    res.json({
        status: true,
        message: 'API Mikrokredensial berhasil berjalan'
    });
});

// Semua route API menggunakan prefix /api/v1
app.use('/api/v1', routes);

module.exports = app;
