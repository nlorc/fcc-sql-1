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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    morphology character varying(30),
    diametre_lightyears integer,
    group_galaxy_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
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
-- Name: group_galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.group_galaxy (
    group_galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type character varying(30)
);


ALTER TABLE public.group_galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_group_group_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_group_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_group_group_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_group_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_group_group_id_seq OWNED BY public.group_galaxy.group_galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(60) NOT NULL,
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    orbit_hours numeric,
    has_atmosphere boolean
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
    name character varying(60) NOT NULL,
    planet_id integer NOT NULL,
    is_in_habitable_zone boolean,
    star_id integer,
    has_atmosphere boolean,
    observations text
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
    name character varying(60) NOT NULL,
    star_id integer NOT NULL,
    galaxy_id integer,
    age integer,
    mass_kg numeric
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: group_galaxy group_galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.group_galaxy ALTER COLUMN group_galaxy_id SET DEFAULT nextval('public.galaxy_group_group_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Andromeda', 1, 'spiral', 152000, 2);
INSERT INTO public.galaxy VALUES ('Milky Way', 2, 'spiral', 87400, 2);
INSERT INTO public.galaxy VALUES ('M32', 4, 'elliptical', NULL, 2);
INSERT INTO public.galaxy VALUES ('Triangulum', 3, 'spiral', 61100, 2);
INSERT INTO public.galaxy VALUES ('NCG 7320', 5, 'spiral', 31170, 1);
INSERT INTO public.galaxy VALUES ('IC 10', 6, 'irregular', 5000, 2);


--
-- Data for Name: group_galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.group_galaxy VALUES (1, 'Stephan''s Quintet', 'compact');
INSERT INTO public.group_galaxy VALUES (2, 'Local Group', 'normal');
INSERT INTO public.group_galaxy VALUES (3, 'NGC 6482', 'fossil');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon', 1, 11, 650.4, false);
INSERT INTO public.moon VALUES ('Deimos', 2, 12, 30, false);
INSERT INTO public.moon VALUES ('Phobos', 3, 12, 7.44, false);
INSERT INTO public.moon VALUES ('Io', 4, 13, 43.2, true);
INSERT INTO public.moon VALUES ('Europa', 5, 13, 85.21, true);
INSERT INTO public.moon VALUES ('Ganymede', 6, 13, 171.72, true);
INSERT INTO public.moon VALUES ('Callisto', 7, 13, 400.56, true);
INSERT INTO public.moon VALUES ('Themisto', 8, 13, 3119.28, NULL);
INSERT INTO public.moon VALUES ('Mimas', 9, 14, 21.6, true);
INSERT INTO public.moon VALUES ('Enceladus', 10, 14, 33.6, true);
INSERT INTO public.moon VALUES ('Tethys', 11, 14, 45.6, false);
INSERT INTO public.moon VALUES ('Dione', 12, 14, 64.8, false);
INSERT INTO public.moon VALUES ('Rhea', 13, 14, 108, false);
INSERT INTO public.moon VALUES ('Titan', 14, 14, 384, true);
INSERT INTO public.moon VALUES ('Iapetus', 15, 14, 1896, NULL);
INSERT INTO public.moon VALUES ('Ariel', 16, 16, 60.48, false);
INSERT INTO public.moon VALUES ('Umbriel', 17, 16, 99.45, NULL);
INSERT INTO public.moon VALUES ('Titania', 18, 16, 208.94, true);
INSERT INTO public.moon VALUES ('Oberon', 19, 16, 323.04, NULL);
INSERT INTO public.moon VALUES ('Miranda', 20, 16, 33.91, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 1, false, 1, false, NULL);
INSERT INTO public.planet VALUES ('Venus', 10, false, 1, true, NULL);
INSERT INTO public.planet VALUES ('Earth', 11, true, 1, true, NULL);
INSERT INTO public.planet VALUES ('Mars', 12, true, 1, true, NULL);
INSERT INTO public.planet VALUES ('Jupiter', 13, false, 1, true, NULL);
INSERT INTO public.planet VALUES ('Saturn', 14, false, 1, true, NULL);
INSERT INTO public.planet VALUES ('Neptune', 15, true, 1, true, NULL);
INSERT INTO public.planet VALUES ('Uranus', 16, false, 1, true, NULL);
INSERT INTO public.planet VALUES ('Proxima Centauri b', 17, true, 4, NULL, NULL);
INSERT INTO public.planet VALUES ('Proxima Centauri d', 18, true, 4, NULL, NULL);
INSERT INTO public.planet VALUES ('51 Pegasi b', 19, NULL, 7, true, NULL);
INSERT INTO public.planet VALUES ('Kepler-186f', 21, true, 8, NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 1, 2, 4600, 1988475);
INSERT INTO public.star VALUES ('Alpha Centauri', 2, 2, 7200, 2187317);
INSERT INTO public.star VALUES ('Sirius', 3, 2, 242, 1988475);
INSERT INTO public.star VALUES ('Proxima Centauri', 4, 2, 4850, 242792187);
INSERT INTO public.star VALUES ('Polaris', 5, 2, 1500, 1020085110);
INSERT INTO public.star VALUES ('Canopus', 6, 2, 33, 1841323220);
INSERT INTO public.star VALUES ('51 Pegasi', 7, 2, 4800, 216743230);
INSERT INTO public.star VALUES ('Kepler-186', 8, 2, 4000, 108172768);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_group_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_group_group_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 21, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: group_galaxy galaxy_group_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.group_galaxy
    ADD CONSTRAINT galaxy_group_pkey PRIMARY KEY (group_galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_unique_name UNIQUE (name);


--
-- Name: group_galaxy group_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.group_galaxy
    ADD CONSTRAINT group_unique_name UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_unique_name UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_unique_name UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_unique_name UNIQUE (name);


--
-- Name: galaxy galaxy_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_group_id_fkey FOREIGN KEY (group_galaxy_id) REFERENCES public.group_galaxy(group_galaxy_id);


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

