
const jwt = require('jsonwebtoken');

const JWT_SECRET = process.env.JWT_SECRET;

function requireAuth(req, res, next) {
    const header = req.headers.authorization || '';
    const [scheme, token] = header.split(' ');

    if (scheme !== 'Bearer' || !token) {
        return res.status(401).json({
            status: false,
            message: 'Token tidak ditemukan'
        });
    }

    try {
        const payload = jwt.verify(token, JWT_SECRET);
        req.user = payload;
        next();
    } catch (error) {
        return res.status(401).json({
            status: false,
            message: 'Token tidak valid atau kedaluwarsa'
        });
    }
}

function requireRole(...roles) {
    return (req, res, next) => {
        if (!req.user) {
            return res.status(401).json({
                status: false,
                message: 'Belum login'
            });
        }

        if (!roles.includes(req.user.role)) {
            return res.status(403).json({
                status: false,
                message: 'Anda tidak memiliki hak akses'
            });
        }

        next();
    };
}

module.exports = { requireAuth, requireRole };
