import express from "express"
import { addMovie, deleteMovie, getWatchlist, updateMovie } from "../utils/db.js"
import { authorizeModification } from "../middleware/authorize.js"

const router = express.Router()

router.get("/:userId", (req, res) => {
    const data = getWatchlist(+req.params.userId)
    if (!data) return res.status(404).json({ error: "user id not found" })
    res.status(200).json({ data })
})

router.post("/:userId/movies", authorizeModification, (req, res) => {
    const { title, genre } = req.body
    const userId = +req.params.userId
    if (!title || !genre || !userId) return res.status(400).json({ error: "Incompleted body request" })
    const movie = addMovie(userId, { title, genre })
    if (!movie) return res.status(404).json({ error: "User not found" })
    res.sendStatus(201)
})

router.put("/:userId/movies/:movieId", authorizeModification, (req, res) => {
    const { title, genre } = req.body
    const { userId, movieId } = req.params
    const validMovieId = +movieId
    if (!title || !genre || !userId || !Number.isInteger(validMovieId) || !(validMovieId > 0)) return res.status(400).json({ error: "Incompleted body request" })
    const movie = updateMovie(+userId, validMovieId, { title, genre })
    if (!movie) return res.status(404).json({ error: "User Or Movie not found" })
    res.sendStatus(200)
})

router.delete("/:userId/movies/:movieId", authorizeModification, (req, res) => {
    const { userId, movieId } = req.params
    const validMovieId = +movieId
    if (!userId || !Number.isInteger(validMovieId) || !(validMovieId > 0)) return res.status(400).json({ error: "Invalided inputs" })
    const isDeleted = deleteMovie(+userId, validMovieId)
    if (!isDeleted) return res.status(404).send({ error: "User or Movie not found" })
    res.sendStatus(200)
})

export default router