
const bcrypt = require('bcryptjs');

const users = [
    {
        id: 1,
        nim: '2026001',
        nama: 'Admin Lab',
        role: 'ADMIN',
        passwordHash: bcrypt.hashSync('admin123', 10)
    },
    {
        id: 2,
        nim: '2026002',
        nama: 'Mahasiswa',
        role: 'MAHASISWA',
        passwordHash: bcrypt.hashSync('mhs123', 10)
    }
];

const jadwal = [
    {
        id: 1,
        mataKuliah: 'Pemrograman Berbasis Platform',
        hari: 'Senin',
        jam: '08.00 - 10.00'
    }
];

const peserta = [
    {
        id: 1,
        nim: '2026002',
        nama: 'Mahasiswa'
    }
];

module.exports = { users, jadwal, peserta };
