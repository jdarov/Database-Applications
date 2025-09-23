--
-- PostgreSQL database dump
--

\restrict n4cBqpPhTvqzJbAD3o6MdWsZRFtlBnnTGPvmz3HOr44ZchGz6RAbsYhhF6TX7gc

-- Dumped from database version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)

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
-- Name: expenses; Type: TABLE; Schema: public; Owner: jdarov
--

CREATE TABLE public.expenses (
    id integer NOT NULL,
    amount numeric(6,2) NOT NULL,
    memo character varying(100) NOT NULL,
    created_on date DEFAULT now() NOT NULL,
    CONSTRAINT positive_amount_only CHECK ((amount >= 0.00))
);


ALTER TABLE public.expenses OWNER TO jdarov;

--
-- Name: expenses_id_seq; Type: SEQUENCE; Schema: public; Owner: jdarov
--

CREATE SEQUENCE public.expenses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.expenses_id_seq OWNER TO jdarov;

--
-- Name: expenses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: jdarov
--

ALTER SEQUENCE public.expenses_id_seq OWNED BY public.expenses.id;


--
-- Name: expenses id; Type: DEFAULT; Schema: public; Owner: jdarov
--

ALTER TABLE ONLY public.expenses ALTER COLUMN id SET DEFAULT nextval('public.expenses_id_seq'::regclass);


--
-- Data for Name: expenses; Type: TABLE DATA; Schema: public; Owner: jdarov
--

COPY public.expenses (id, amount, memo, created_on) FROM stdin;
1	14.56	Pencils	2025-09-22
2	3.29	Coffee	2025-09-22
3	49.99	Text Editor	2025-09-22
4	12.50	Pizza	2025-09-22
\.


--
-- Name: expenses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: jdarov
--

SELECT pg_catalog.setval('public.expenses_id_seq', 4, true);


--
-- Name: expenses expenses_pkey; Type: CONSTRAINT; Schema: public; Owner: jdarov
--

ALTER TABLE ONLY public.expenses
    ADD CONSTRAINT expenses_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict n4cBqpPhTvqzJbAD3o6MdWsZRFtlBnnTGPvmz3HOr44ZchGz6RAbsYhhF6TX7gc

