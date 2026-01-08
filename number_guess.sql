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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
    user_id integer,
    guesses integer NOT NULL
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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 919);
INSERT INTO public.games VALUES (2, 2, 361);
INSERT INTO public.games VALUES (3, 1, 909);
INSERT INTO public.games VALUES (4, 1, 864);
INSERT INTO public.games VALUES (5, 1, 377);
INSERT INTO public.games VALUES (6, 3, 127);
INSERT INTO public.games VALUES (7, 4, 262);
INSERT INTO public.games VALUES (8, 3, 601);
INSERT INTO public.games VALUES (9, 3, 902);
INSERT INTO public.games VALUES (10, 3, 665);
INSERT INTO public.games VALUES (11, 5, 222);
INSERT INTO public.games VALUES (12, 6, 121);
INSERT INTO public.games VALUES (13, 5, 658);
INSERT INTO public.games VALUES (14, 5, 140);
INSERT INTO public.games VALUES (15, 5, 544);
INSERT INTO public.games VALUES (16, 7, 516);
INSERT INTO public.games VALUES (17, 8, 612);
INSERT INTO public.games VALUES (18, 7, 796);
INSERT INTO public.games VALUES (19, 7, 270);
INSERT INTO public.games VALUES (20, 7, 908);
INSERT INTO public.games VALUES (21, 9, 480);
INSERT INTO public.games VALUES (22, 10, 677);
INSERT INTO public.games VALUES (23, 9, 791);
INSERT INTO public.games VALUES (24, 9, 357);
INSERT INTO public.games VALUES (25, 9, 84);
INSERT INTO public.games VALUES (26, 11, 862);
INSERT INTO public.games VALUES (27, 11, 853);
INSERT INTO public.games VALUES (28, 12, 919);
INSERT INTO public.games VALUES (29, 12, 170);
INSERT INTO public.games VALUES (30, 11, 727);
INSERT INTO public.games VALUES (31, 11, 225);
INSERT INTO public.games VALUES (32, 11, 579);
INSERT INTO public.games VALUES (33, 13, 352);
INSERT INTO public.games VALUES (34, 13, 454);
INSERT INTO public.games VALUES (35, 14, 253);
INSERT INTO public.games VALUES (36, 14, 264);
INSERT INTO public.games VALUES (37, 13, 502);
INSERT INTO public.games VALUES (38, 13, 280);
INSERT INTO public.games VALUES (39, 13, 986);
INSERT INTO public.games VALUES (40, 15, 560);
INSERT INTO public.games VALUES (41, 15, 150);
INSERT INTO public.games VALUES (42, 16, 544);
INSERT INTO public.games VALUES (43, 16, 62);
INSERT INTO public.games VALUES (44, 15, 59);
INSERT INTO public.games VALUES (45, 15, 953);
INSERT INTO public.games VALUES (46, 15, 381);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1767875178342');
INSERT INTO public.users VALUES (2, 'user_1767875178341');
INSERT INTO public.users VALUES (3, 'user_1767875301318');
INSERT INTO public.users VALUES (4, 'user_1767875301317');
INSERT INTO public.users VALUES (5, 'user_1767875309838');
INSERT INTO public.users VALUES (6, 'user_1767875309837');
INSERT INTO public.users VALUES (7, 'user_1767875316831');
INSERT INTO public.users VALUES (8, 'user_1767875316830');
INSERT INTO public.users VALUES (9, 'user_1767875372015');
INSERT INTO public.users VALUES (10, 'user_1767875372014');
INSERT INTO public.users VALUES (11, 'user_1767875626128');
INSERT INTO public.users VALUES (12, 'user_1767875626127');
INSERT INTO public.users VALUES (13, 'user_1767875664994');
INSERT INTO public.users VALUES (14, 'user_1767875664993');
INSERT INTO public.users VALUES (15, 'user_1767875715418');
INSERT INTO public.users VALUES (16, 'user_1767875715417');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 46, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 16, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

