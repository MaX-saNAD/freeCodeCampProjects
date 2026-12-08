import jwt from "jsonwebtoken"

export function signToken(payload) {
    return jwt.sign(payload, process.env.JWT_SECRET, { expiresIn: "1d" })
}

export function verfiyToken(token) {
    try {

        return jwt.verify(token, process.env.JWT_SECRET) ?? null
    } catch (error) {
        return null
    }
}
