import express from "express"
import bcrypt from "bcryptjs"
import { signToken } from "../utils/jwt.js"
import { findByEmail, readUsers, writeUsers } from "../utils/db.js"
import authenticate from "../middleware/authenticate.js"
import { blacklistToken } from "../utils/token-blacklist.js"
const router = express.Router()

router.get("/profile", authenticate, (req, res) => {
    res.json({ user: req.user })
})

router.post("/register", async (req, res) => {
    const { email, password } = req.body
    if (!email || !password) return res.status(400).json({ error: "Email and password are required" })
    if (findByEmail(email)) return res.status(409).json({ message: "Email already is use" })

    const passwordHash = await bcrypt.hash(password, 10)

    const newUser = {
        id: crypto.randomUUID(),
        email,
        passwordHash,
        role: "user"
    }
    const users = readUsers()
    users.push(newUser)
    writeUsers(users)
    const { passwordHash: _, ...safeUser } = newUser
    const token = signToken(safeUser)
    res.status(201).json({ message: "User Created Successfully", token })
})

router.post("/login", async (req, res) => {
    const { email, password } = req.body
    if (!email || !password) return res.status(400).json({ error: "Email and password are required" })
    const user = findByEmail(email)
    if (!user) return res.status(401).json({ error: "Invalid credentials" })

    const matches = await bcrypt.compare(password, user["passwordHash"])
    if (!matches) return res.status(401).json({ error: "Invalid credentials" })
    const { passwordHash: _, ...safeUser } = user
    const token = signToken(safeUser)
    res.status(200).json({ message: "message", token })
})

router.post("/logout", authenticate, (req, res) => {
    const token = req.headers.authorization.split(" ")[1];
    blacklistToken(token);
    res.json({ message: "Logged out successfully" });
});

export default router


