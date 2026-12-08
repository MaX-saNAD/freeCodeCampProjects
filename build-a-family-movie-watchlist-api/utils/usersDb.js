import fs from 'fs'
import path from 'path'

const USER_PATH = path.join(import.meta.dirname, '../data/users.json')

export function readUsersData() {
    return JSON.parse(fs.readFileSync(USER_PATH, 'utf-8'))
}

export function findByUsername(username) {
    return readUsersData().find((u) => u.username === username) || null;
}

export function findById(id) {
    return readUsersData().find((u) => u.id === id) || null;
}

export function writeUsersData(data) {
    return fs.writeFileSync(USER_PATH, JSON.stringify(data, null, 2))
}

