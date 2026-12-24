
const express = require('express');

const authRouter = require('./auth');
const adminRouter = require('./admin');
const jadwalRouter = require('./jadwal');
const pesertaRouter = require('./peserta');

const router = express.Router();

router.use('/auth', authRouter);
router.use('/admin', adminRouter);
router.use('/jadwal', jadwalRouter);
router.use('/peserta', pesertaRouter);

module.exports = router;
