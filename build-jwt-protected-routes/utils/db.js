import path from "path"
import fs from "fs"
const DB_PATH = path.join(import.meta.dirname, "../data/users.json")

export function readUsers() {
    const data = fs.readFileSync(DB_PATH, "utf8").trim()
    return data ? JSON.parse(data) : []
}

export function writeUsers(users) {
    fs.writeFileSync(DB_PATH, JSON.stringify(users, null, 2))
}

export function findByEmail(email) {
    return readUsers().find(e => (e.email).trim() === email.trim()) ?? null
}

export function findById(id) {
    return readUsers().find(e => (e.id).trim() === id.trim()) ?? null
}