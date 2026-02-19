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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    distance_across_in_kilometers numeric NOT NULL,
    star_id integer NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    distance_across_in_lightyears numeric NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    distance_across_in_kilometers numeric NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    distance_across_in_kilometers numeric NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text NOT NULL,
    distance_across_in_kilometers numeric NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 4500, 413, false, true, 'Largest object in the asteroid belt', 940, 1);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 4500, 429, false, false, 'Second most massive asteroid', 525, 1);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 4500, 450, false, false, 'One of the largest asteroids in the Solar System', 512, 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 0, true, false, 'Our home spiral galaxy', 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 2537000, false, false, 'The nearest major galaxy to the Milky Way', 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 3000000, false, false, 'A small spiral galaxy in the Local Group', 60000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13000, 29000000, false, false, 'Notable for its dominant central bulge', 50000);
INSERT INTO public.galaxy VALUES (5, 'Black Eye', 13200, 17000000, false, false, 'Known for its dark band of absorbing dust', 52000);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 400, 23000000, false, false, 'A classic spiral galaxy', 60000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 4500, 0, false, true, 'Earths only natural satellite', 3474, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 4000, 225, false, false, 'Larger of the two Martian moons', 22, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 4000, 225, false, false, 'Smaller of the two Martian moons', 12, 2);
INSERT INTO public.moon VALUES (4, 'Io', 4500, 778, false, true, 'Most geologically active body in solar system', 3643, 3);
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 778, false, true, 'Has a liquid water ocean under ice', 3121, 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 778, false, true, 'Largest moon in the solar system', 5268, 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 778, false, true, 'Most heavily cratered object in solar system', 4821, 3);
INSERT INTO public.moon VALUES (8, 'Titan', 4500, 1400, false, true, 'Only moon with a dense atmosphere', 5149, 4);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4500, 1400, false, true, 'Shoots plumes of water into space', 504, 4);
INSERT INTO public.moon VALUES (10, 'Mimas', 4500, 1400, false, true, 'The Smallest spherical astronomical body', 396, 4);
INSERT INTO public.moon VALUES (11, 'Rhea', 4500, 1400, false, true, 'Second largest moon of Saturn', 1527, 4);
INSERT INTO public.moon VALUES (12, 'Iapetus', 4500, 1400, false, true, 'Notable for its two-tone coloring', 1469, 4);
INSERT INTO public.moon VALUES (13, 'Miranda', 4500, 2871, false, true, 'Extreme varied topography', 471, 7);
INSERT INTO public.moon VALUES (14, 'Ariel', 4500, 2871, false, true, 'Brightest of Uranus moons', 1158, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', 4500, 2871, false, true, 'Darkest of the large moons of Uranus', 1169, 7);
INSERT INTO public.moon VALUES (16, 'Titania', 4500, 2871, false, true, 'Largest moon of Uranus', 1577, 7);
INSERT INTO public.moon VALUES (17, 'Oberon', 4500, 2871, false, true, 'Outermost major moon of Uranus', 1522, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 4500, 4495, false, true, 'Orbits Neptune in a retrograde direction', 2706, 8);
INSERT INTO public.moon VALUES (19, 'Nereid', 4500, 4495, false, false, 'Highly eccentric orbit', 340, 8);
INSERT INTO public.moon VALUES (20, 'Proteus', 4500, 4495, false, false, 'Largest of Neptunes inner moons', 420, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4543, 0, true, true, 'The only known planet with life', 12742, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4603, 225, false, true, 'The Red Planet', 6779, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 4603, 778, false, true, 'The largest planet in our system', 139820, 1);
INSERT INTO public.planet VALUES (4, 'Saturn', 4503, 1400, false, true, 'Famous for its prominent ring system', 116460, 1);
INSERT INTO public.planet VALUES (5, 'Mercury', 4503, 77, false, true, 'Smallest planet in our solar system', 4879, 1);
INSERT INTO public.planet VALUES (6, 'Venus', 4503, 41, false, true, 'Often called Earths twin', 12104, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 4503, 2871, false, true, 'An ice giant with a tilted axis', 50724, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4503, 4495, false, true, 'The most distant planet from the Sun', 49244, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 4850, 4, false, true, 'Exoplanet orbiting Proxima Centauri', 13000, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-186f', 4000, 582, false, true, 'An Earth-size planet in a habitable zone', 15000, 3);
INSERT INTO public.planet VALUES (11, 'Alpha Centauri Bb', 6000, 4, false, true, 'Disputed exoplanet', 12000, 3);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 7000, 20, false, true, 'Unconfirmed exoplanet', 19000, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 0, true, true, 'The heart of our solar system', 1392700, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4850, 4, false, true, 'The closest star to the Sun', 214570, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 6000, 4, false, true, 'Primary component of nearest star system', 1700000, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 10, 642, false, true, 'A red supergiant in Orion', 1234000000, 1);
INSERT INTO public.star VALUES (5, 'Sirius', 242, 8, false, true, 'The brightest star in the night sky', 2380000, 1);
INSERT INTO public.star VALUES (6, 'Vega', 455, 25, false, true, 'One of the most studied stars after the Sun', 3800000, 1);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: star star_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key1 UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

