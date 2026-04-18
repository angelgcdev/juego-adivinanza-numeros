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

INSERT INTO public.games VALUES (1, 1, 6);
INSERT INTO public.games VALUES (2, 2, 11);
INSERT INTO public.games VALUES (3, 3, 269);
INSERT INTO public.games VALUES (4, 3, 699);
INSERT INTO public.games VALUES (5, 4, 464);
INSERT INTO public.games VALUES (6, 4, 347);
INSERT INTO public.games VALUES (7, 3, 598);
INSERT INTO public.games VALUES (8, 3, 601);
INSERT INTO public.games VALUES (9, 3, 952);
INSERT INTO public.games VALUES (10, 5, 68);
INSERT INTO public.games VALUES (11, 5, 149);
INSERT INTO public.games VALUES (12, 6, 770);
INSERT INTO public.games VALUES (13, 6, 587);
INSERT INTO public.games VALUES (14, 5, 446);
INSERT INTO public.games VALUES (15, 5, 928);
INSERT INTO public.games VALUES (16, 5, 550);
INSERT INTO public.games VALUES (17, 7, 870);
INSERT INTO public.games VALUES (18, 7, 826);
INSERT INTO public.games VALUES (19, 8, 326);
INSERT INTO public.games VALUES (20, 8, 314);
INSERT INTO public.games VALUES (21, 7, 816);
INSERT INTO public.games VALUES (22, 7, 104);
INSERT INTO public.games VALUES (23, 7, 911);
INSERT INTO public.games VALUES (24, 9, 337);
INSERT INTO public.games VALUES (25, 9, 453);
INSERT INTO public.games VALUES (26, 10, 532);
INSERT INTO public.games VALUES (27, 10, 59);
INSERT INTO public.games VALUES (28, 9, 717);
INSERT INTO public.games VALUES (29, 9, 51);
INSERT INTO public.games VALUES (30, 9, 33);
INSERT INTO public.games VALUES (31, 11, 403);
INSERT INTO public.games VALUES (32, 11, 733);
INSERT INTO public.games VALUES (33, 12, 905);
INSERT INTO public.games VALUES (34, 12, 137);
INSERT INTO public.games VALUES (35, 11, 974);
INSERT INTO public.games VALUES (36, 11, 660);
INSERT INTO public.games VALUES (37, 11, 9);
INSERT INTO public.games VALUES (38, 13, 513);
INSERT INTO public.games VALUES (39, 13, 924);
INSERT INTO public.games VALUES (40, 14, 824);
INSERT INTO public.games VALUES (41, 14, 466);
INSERT INTO public.games VALUES (42, 13, 819);
INSERT INTO public.games VALUES (43, 13, 521);
INSERT INTO public.games VALUES (44, 13, 217);
INSERT INTO public.games VALUES (45, 15, 1);
INSERT INTO public.games VALUES (46, 16, 579);
INSERT INTO public.games VALUES (47, 16, 324);
INSERT INTO public.games VALUES (48, 17, 931);
INSERT INTO public.games VALUES (49, 17, 655);
INSERT INTO public.games VALUES (50, 16, 497);
INSERT INTO public.games VALUES (51, 16, 189);
INSERT INTO public.games VALUES (52, 16, 325);
INSERT INTO public.games VALUES (53, 18, 505);
INSERT INTO public.games VALUES (54, 18, 178);
INSERT INTO public.games VALUES (55, 19, 896);
INSERT INTO public.games VALUES (56, 19, 146);
INSERT INTO public.games VALUES (57, 18, 324);
INSERT INTO public.games VALUES (58, 18, 242);
INSERT INTO public.games VALUES (59, 18, 204);
INSERT INTO public.games VALUES (60, 15, 1);
INSERT INTO public.games VALUES (61, 20, 4);
INSERT INTO public.games VALUES (62, 21, 795);
INSERT INTO public.games VALUES (63, 21, 821);
INSERT INTO public.games VALUES (64, 22, 745);
INSERT INTO public.games VALUES (65, 22, 901);
INSERT INTO public.games VALUES (66, 21, 295);
INSERT INTO public.games VALUES (67, 21, 338);
INSERT INTO public.games VALUES (68, 21, 934);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'luis');
INSERT INTO public.users VALUES (2, 'tomas');
INSERT INTO public.users VALUES (3, 'user_1776478938437');
INSERT INTO public.users VALUES (4, 'user_1776478938436');
INSERT INTO public.users VALUES (5, 'user_1776478983918');
INSERT INTO public.users VALUES (6, 'user_1776478983917');
INSERT INTO public.users VALUES (7, 'user_1776479073713');
INSERT INTO public.users VALUES (8, 'user_1776479073712');
INSERT INTO public.users VALUES (9, 'user_1776479080929');
INSERT INTO public.users VALUES (10, 'user_1776479080928');
INSERT INTO public.users VALUES (11, 'user_1776479086761');
INSERT INTO public.users VALUES (12, 'user_1776479086760');
INSERT INTO public.users VALUES (13, 'user_1776479176290');
INSERT INTO public.users VALUES (14, 'user_1776479176289');
INSERT INTO public.users VALUES (15, 'angel');
INSERT INTO public.users VALUES (16, 'user_1776479306722');
INSERT INTO public.users VALUES (17, 'user_1776479306721');
INSERT INTO public.users VALUES (18, 'user_1776479381571');
INSERT INTO public.users VALUES (19, 'user_1776479381570');
INSERT INTO public.users VALUES (20, 'bob');
INSERT INTO public.users VALUES (21, 'user_1776479491429');
INSERT INTO public.users VALUES (22, 'user_1776479491428');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 68, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 22, true);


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

