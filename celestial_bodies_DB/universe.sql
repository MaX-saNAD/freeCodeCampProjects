--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    galaxy_id integer
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    diameter_in_kpc numeric,
    discoverd_at integer,
    still_exists boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    diameter_in_kpc numeric,
    discoverd_at integer,
    still_exists boolean NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    diameter_in_kpc numeric,
    discoverd_at integer,
    still_exists boolean NOT NULL,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    diameter_in_kpc numeric,
    discoverd_at integer,
    galaxy_id integer NOT NULL,
    still_exists boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Prominent winter constellation located on the celestial equator', 1);
INSERT INTO public.constellation VALUES (2, 'Andromeda', 'Northern constellation named after the mythical princess', 2);
INSERT INTO public.constellation VALUES (3, 'Ursa Major', 'Northern sky constellation containing the Big Dipper', 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home barred spiral galaxy', 13600, true, 26.8, 1610, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral galaxy to the Milky Way', 10000, false, 46.56, 964, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third-largest galaxy in the Local Group', 12000, false, 18.74, 1654, true);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Supergiant elliptical galaxy in Virgo', 13200, false, 40.55, 1781, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Peculiar galaxy with a bright nucleus and dust lane', 13250, false, 15.0, 1781, true);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Interacting grand-design spiral galaxy', 400, false, 23.58, 1773, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth''s sole natural satellite', 4510, false, 0.00000000000000011, 0, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger and closer moon of Mars', 4500, false, 0.0000000000000000007, 1877, true, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller and outer moon of Mars', 4500, false, 0.0000000000000000004, 1877, true, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Innermost Galilean moon of Jupiter', 4500, false, 0.00000000000000012, 1610, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Smallest Galilean moon with a subsurface ocean', 4500, false, 0.0000000000000001, 1610, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the Solar System', 4500, false, 0.00000000000000017, 1610, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Second-largest moon of Jupiter', 4500, false, 0.00000000000000016, 1610, true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Largest moon of Saturn with a dense atmosphere', 4500, false, 0.00000000000000017, 1655, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Sixth-largest moon of Saturn with icy geysers', 4500, false, 0.000000000000000016, 1789, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Moon of Saturn known for the Herschel crater', 4500, false, 0.000000000000000013, 1789, true, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Second-largest moon of Saturn', 4500, false, 0.000000000000000049, 1672, true, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 'Moon of Saturn discovered by Cassini', 4500, false, 0.000000000000000036, 1684, true, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', 'Mid-sized icy moon of Saturn', 4500, false, 0.000000000000000034, 1684, true, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'Third-largest moon of Saturn with two-tone coloration', 4500, false, 0.000000000000000048, 1671, true, 6);
INSERT INTO public.moon VALUES (15, 'Titania', 'Largest moon of Uranus', 4500, false, 0.000000000000000051, 1787, true, 7);
INSERT INTO public.moon VALUES (16, 'Oberon', 'Outermost major moon of Uranus', 4500, false, 0.000000000000000049, 1787, true, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Darkest major moon of Uranus', 4500, false, 0.000000000000000038, 1851, true, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 'Fourth-largest moon of Uranus', 4500, false, 0.000000000000000037, 1851, true, 7);
INSERT INTO public.moon VALUES (19, 'Miranda', 'Smallest and innermost of Uranus''s round moons', 4500, false, 0.000000000000000015, 1948, true, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 'Largest natural satellite of Neptune', 4500, false, 0.000000000000000088, 1846, true, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest and innermost planet in the Solar System', 4500, false, 0.00000000000000016, 0, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet from the Sun with a dense atmosphere', 4500, false, 0.00000000000000039, 0, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Third planet from the Sun and home to life', 4540, true, 0.00000000000000041, 0, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Fourth planet from the Sun, known as the Red Planet', 4600, false, 0.00000000000000022, 0, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in the Solar System', 4600, false, 0.0000000000000045, 0, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant famous for its prominent ring system', 4500, false, 0.0000000000000038, 0, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with a tilted rotation axis', 4500, false, 0.0000000000000016, 1781, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Outermost major planet in the Solar System', 4500, false, 0.0000000000000016, 1846, true, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Exoplanet orbiting in the habitable zone', 4850, false, 0.00000000000000045, 2016, true, 2);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 'Candidate super-Earth exoplanet', 4850, false, 0.0000000000000008, 2019, true, 2);
INSERT INTO public.planet VALUES (11, 'Proxima Centauri d', 'Sub-Earth exoplanet orbiting Proxima Centauri', 4850, false, 0.00000000000000033, 2022, true, 2);
INSERT INTO public.planet VALUES (12, 'Kepler-452b', 'Super-Earth exoplanet orbiting a Sun-like star', 6000, false, 0.00000000000000066, 2015, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type main-sequence star at the center of our Solar System', 4600, false, 0.000000000000045, 0, 1, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest known star to the Sun', 4850, false, 0.000000000000007, 1915, 1, true);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in Earth''s night sky', 242, false, 0.000000000000077, 0, 1, true);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant star in the constellation Orion', 10, false, 0.00000000004, 1836, 1, true);
INSERT INTO public.star VALUES (5, 'Alpheratz', 'Brightest star in the constellation Andromeda', 60, false, 0.00000000000012, 1781, 2, true);
INSERT INTO public.star VALUES (6, 'Mirach', 'Prominent red giant star in Andromeda', 1000, false, 0.0000000000045, 150, 2, true);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: constellation constellation_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

