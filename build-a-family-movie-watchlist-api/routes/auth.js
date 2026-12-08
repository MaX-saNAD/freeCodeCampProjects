import express from 'express'
import bcrypt from 'bcryptjs'
import { signToken } from '../utils/jwt.js'
import { findByUsername, readUsersData, writeUsersData } from '../utils/usersDb.js'
import { authenticate } from '../middleware/authenticate.js'
import { blacklistToken } from '../middleware/token-blacklist.js'

const router = express.Router()
const salt = +process.env.SALT

router.post('/login', async (req, res) => {
    const { username, password } = req.body
    if (!username || !password)
        return res.status(400).json({ error: 'Invalid Credential' })

    const user = findByUsername(username)
    if (!user) return res.status(401).json({ error: 'Invalid Credential' })

    const match = await bcrypt.compare(password, user.passwordHash)
    if (!match) return res.status(401).json({ error: 'Invalid Credential' })

    const { passwordHash: _, ...safeUser } = user
    const token = signToken(safeUser)
    res.status(200).json({ token })
})

router.post('/register', async (req, res) => {
    const { username, password, name, role } = req?.body
    if (!username || !password || !name || !role)
        return res.status(400).json({ error: 'Invalid Credential' })
    if (findByUsername(username))
        return res.status(409).json({ error: 'Username is already existed' })

    const passwordHash = await bcrypt.hash(password, salt)
    const users = readUsersData()
    const newUser = {
        id: Math.max(...users.map((e) => e.id)) + 1,
        name,
        username,
        passwordHash,
        role,
    }
    users.push(newUser)
    writeUsersData(users)
    const { passwordHash: _, ...safeUser } = newUser
    const token = signToken(safeUser)
    res.status(201).json({ message: 'User Created Successfully', token })
})

router.post('/logout', authenticate, (req, res) => {
    const token = req.headers.authorization.split(' ')[1]
    blacklistToken(token)
    console.log(token)
    res.json({ message: 'Logged out successfully' })
})

export default router
