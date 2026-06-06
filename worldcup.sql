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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL,
    year integer NOT NULL,
    round character varying(255) NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (129, 141, 142, 4, 2, 2018, 'Final');
INSERT INTO public.games VALUES (130, 143, 144, 2, 0, 2018, 'Third Place');
INSERT INTO public.games VALUES (131, 142, 144, 2, 1, 2018, 'Semi-Final');
INSERT INTO public.games VALUES (132, 141, 143, 1, 0, 2018, 'Semi-Final');
INSERT INTO public.games VALUES (133, 142, 145, 3, 2, 2018, 'Quarter-Final');
INSERT INTO public.games VALUES (134, 144, 146, 2, 0, 2018, 'Quarter-Final');
INSERT INTO public.games VALUES (135, 143, 147, 2, 1, 2018, 'Quarter-Final');
INSERT INTO public.games VALUES (136, 141, 148, 2, 0, 2018, 'Quarter-Final');
INSERT INTO public.games VALUES (137, 144, 149, 2, 1, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (138, 146, 150, 1, 0, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (139, 143, 151, 3, 2, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (140, 147, 152, 2, 0, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (141, 142, 153, 2, 1, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (142, 145, 154, 2, 1, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (143, 148, 155, 2, 1, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (144, 141, 156, 4, 3, 2018, 'Eighth-Final');
INSERT INTO public.games VALUES (145, 157, 156, 1, 0, 2014, 'Final');
INSERT INTO public.games VALUES (146, 158, 147, 3, 0, 2014, 'Third Place');
INSERT INTO public.games VALUES (147, 156, 158, 1, 0, 2014, 'Semi-Final');
INSERT INTO public.games VALUES (148, 157, 147, 7, 1, 2014, 'Semi-Final');
INSERT INTO public.games VALUES (149, 158, 159, 1, 0, 2014, 'Quarter-Final');
INSERT INTO public.games VALUES (150, 156, 143, 1, 0, 2014, 'Quarter-Final');
INSERT INTO public.games VALUES (151, 147, 149, 2, 1, 2014, 'Quarter-Final');
INSERT INTO public.games VALUES (152, 157, 141, 1, 0, 2014, 'Quarter-Final');
INSERT INTO public.games VALUES (153, 147, 160, 2, 1, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (154, 149, 148, 2, 0, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (155, 141, 161, 2, 0, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (156, 157, 162, 2, 1, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (157, 158, 152, 2, 1, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (158, 159, 163, 2, 1, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (159, 156, 150, 1, 0, 2014, 'Eighth-Final');
INSERT INTO public.games VALUES (160, 143, 164, 2, 1, 2014, 'Eighth-Final');


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (141, 'France');
INSERT INTO public.teams VALUES (142, 'Croatia');
INSERT INTO public.teams VALUES (143, 'Belgium');
INSERT INTO public.teams VALUES (144, 'England');
INSERT INTO public.teams VALUES (145, 'Russia');
INSERT INTO public.teams VALUES (146, 'Sweden');
INSERT INTO public.teams VALUES (147, 'Brazil');
INSERT INTO public.teams VALUES (148, 'Uruguay');
INSERT INTO public.teams VALUES (149, 'Colombia');
INSERT INTO public.teams VALUES (150, 'Switzerland');
INSERT INTO public.teams VALUES (151, 'Japan');
INSERT INTO public.teams VALUES (152, 'Mexico');
INSERT INTO public.teams VALUES (153, 'Denmark');
INSERT INTO public.teams VALUES (154, 'Spain');
INSERT INTO public.teams VALUES (155, 'Portugal');
INSERT INTO public.teams VALUES (156, 'Argentina');
INSERT INTO public.teams VALUES (157, 'Germany');
INSERT INTO public.teams VALUES (158, 'Netherlands');
INSERT INTO public.teams VALUES (159, 'Costa Rica');
INSERT INTO public.teams VALUES (160, 'Chile');
INSERT INTO public.teams VALUES (161, 'Nigeria');
INSERT INTO public.teams VALUES (162, 'Algeria');
INSERT INTO public.teams VALUES (163, 'Greece');
INSERT INTO public.teams VALUES (164, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 160, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 164, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games fk_games_opponent; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_games_opponent FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games fk_games_winner; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_games_winner FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--
