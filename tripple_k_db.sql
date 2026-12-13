--
-- PostgreSQL database dump
--

\restrict t9i4Q34ATQwCBjGalQczAIAe35baAeFmLcs6k2aLlDbHMSwoExMfwbmshzLONDe

-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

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
-- Name: case_research_loans; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.case_research_loans (
    loan_no integer NOT NULL,
    resource_no integer NOT NULL,
    case_no integer NOT NULL,
    checkout_on date NOT NULL,
    return_on date,
    CONSTRAINT case_research_loans_check CHECK (((return_on IS NULL) OR (return_on >= checkout_on)))
);


ALTER TABLE public.case_research_loans OWNER TO postgres;

--
-- Name: case_research_loans_loan_no_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.case_research_loans_loan_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.case_research_loans_loan_no_seq OWNER TO postgres;

--
-- Name: case_research_loans_loan_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.case_research_loans_loan_no_seq OWNED BY public.case_research_loans.loan_no;


--
-- Name: cases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cases (
    case_no integer NOT NULL,
    client_no integer NOT NULL,
    case_title character varying(150) NOT NULL,
    description text,
    status character varying(20) DEFAULT 'open'::character varying NOT NULL,
    opened_on date NOT NULL,
    CONSTRAINT cases_case_title_check CHECK ((length(TRIM(BOTH FROM case_title)) > 0)),
    CONSTRAINT cases_status_check CHECK (((status)::text = ANY ((ARRAY['open'::character varying, 'under_investigation'::character varying, 'closed'::character varying])::text[])))
);


ALTER TABLE public.cases OWNER TO postgres;

--
-- Name: cases_case_no_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cases_case_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cases_case_no_seq OWNER TO postgres;

--
-- Name: cases_case_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cases_case_no_seq OWNED BY public.cases.case_no;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clients (
    client_no integer NOT NULL,
    full_name character varying(100) NOT NULL,
    phone character varying(15) NOT NULL,
    address character varying(150),
    notes text,
    CONSTRAINT clients_full_name_check CHECK ((length(TRIM(BOTH FROM full_name)) > 0))
);


ALTER TABLE public.clients OWNER TO postgres;

--
-- Name: clients_client_no_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clients_client_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clients_client_no_seq OWNER TO postgres;

--
-- Name: clients_client_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clients_client_no_seq OWNED BY public.clients.client_no;


--
-- Name: legal_resources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.legal_resources (
    resource_no integer NOT NULL,
    isbn character varying(17),
    title character varying(200) NOT NULL,
    practice_area character varying(50) NOT NULL,
    availability character varying(12) DEFAULT 'available'::character varying NOT NULL,
    CONSTRAINT legal_resources_availability_check CHECK (((availability)::text = ANY ((ARRAY['available'::character varying, 'checked_out'::character varying])::text[]))),
    CONSTRAINT legal_resources_title_check CHECK ((length(TRIM(BOTH FROM title)) > 0))
);


ALTER TABLE public.legal_resources OWNER TO postgres;

--
-- Name: legal_resources_resource_no_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.legal_resources_resource_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.legal_resources_resource_no_seq OWNER TO postgres;

--
-- Name: legal_resources_resource_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.legal_resources_resource_no_seq OWNED BY public.legal_resources.resource_no;


--
-- Name: retainer_payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.retainer_payments (
    payment_no integer NOT NULL,
    case_no integer NOT NULL,
    amount_kes numeric(10,2) NOT NULL,
    payment_status character varying(10) NOT NULL,
    paid_on date,
    CONSTRAINT retainer_payments_amount_kes_check CHECK ((amount_kes > (0)::numeric)),
    CONSTRAINT retainer_payments_payment_status_check CHECK (((payment_status)::text = ANY ((ARRAY['paid'::character varying, 'unpaid'::character varying, 'partial'::character varying])::text[])))
);


ALTER TABLE public.retainer_payments OWNER TO postgres;

--
-- Name: retainer_payments_payment_no_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.retainer_payments_payment_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.retainer_payments_payment_no_seq OWNER TO postgres;

--
-- Name: retainer_payments_payment_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.retainer_payments_payment_no_seq OWNED BY public.retainer_payments.payment_no;


--
-- Name: case_research_loans loan_no; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.case_research_loans ALTER COLUMN loan_no SET DEFAULT nextval('public.case_research_loans_loan_no_seq'::regclass);


--
-- Name: cases case_no; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cases ALTER COLUMN case_no SET DEFAULT nextval('public.cases_case_no_seq'::regclass);


--
-- Name: clients client_no; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients ALTER COLUMN client_no SET DEFAULT nextval('public.clients_client_no_seq'::regclass);


--
-- Name: legal_resources resource_no; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.legal_resources ALTER COLUMN resource_no SET DEFAULT nextval('public.legal_resources_resource_no_seq'::regclass);


--
-- Name: retainer_payments payment_no; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retainer_payments ALTER COLUMN payment_no SET DEFAULT nextval('public.retainer_payments_payment_no_seq'::regclass);


--
-- Data for Name: case_research_loans; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.case_research_loans VALUES (1, 1, 1, '2026-11-22', NULL);
INSERT INTO public.case_research_loans VALUES (2, 2, 2, '2026-10-07', NULL);
INSERT INTO public.case_research_loans VALUES (3, 3, 3, '2025-04-14', '2025-05-02');
INSERT INTO public.case_research_loans VALUES (4, 4, 4, '2026-12-02', '2026-12-05');


--
-- Data for Name: cases; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cases VALUES (1, 1, 'Election Petition', 'Petition over the county results', 'open', '2026-11-20');
INSERT INTO public.cases VALUES (2, 2, 'Cyber Crime', 'Defence in a phishing charge', 'under_investigation', '2026-10-05');
INSERT INTO public.cases VALUES (3, 3, 'Land Dispute', 'Boundary dispute over a plot', 'closed', '2025-04-12');
INSERT INTO public.cases VALUES (4, 1, 'Defamation', 'Claim over a social media post', 'open', '2026-12-01');


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.clients VALUES (1, 'Kipruto Arusei', '0733 000 301', 'Eldoret', 'Election petition client');
INSERT INTO public.clients VALUES (2, 'John Kamau', '0733 000 302', 'Nyeri', NULL);
INSERT INTO public.clients VALUES (3, 'Grace Nduta', '0733 000 303', NULL, 'Referred by a past client');


--
-- Data for Name: legal_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.legal_resources VALUES (1, '978-9966000011', 'Elections Act 2011', 'Constitutional Law', 'checked_out');
INSERT INTO public.legal_resources VALUES (2, '978-9966000028', 'Computer Misuse and Cybercrimes Act 2018', 'Criminal Law', 'checked_out');
INSERT INTO public.legal_resources VALUES (3, '978-9966000035', 'Land Registration Act 2012', 'Property Law', 'available');
INSERT INTO public.legal_resources VALUES (4, NULL, 'Constitution of Kenya 2010', 'Constitutional Law', 'available');


--
-- Data for Name: retainer_payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.retainer_payments VALUES (1, 1, 50000.00, 'paid', '2026-11-21');
INSERT INTO public.retainer_payments VALUES (2, 2, 30000.00, 'partial', '2026-10-06');
INSERT INTO public.retainer_payments VALUES (3, 3, 80000.00, 'paid', '2025-04-13');
INSERT INTO public.retainer_payments VALUES (4, 4, 25000.00, 'unpaid', NULL);


--
-- Name: case_research_loans_loan_no_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.case_research_loans_loan_no_seq', 4, true);


--
-- Name: cases_case_no_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cases_case_no_seq', 4, true);


--
-- Name: clients_client_no_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clients_client_no_seq', 3, true);


--
-- Name: legal_resources_resource_no_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.legal_resources_resource_no_seq', 4, true);


--
-- Name: retainer_payments_payment_no_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.retainer_payments_payment_no_seq', 4, true);


--
-- Name: case_research_loans case_research_loans_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.case_research_loans
    ADD CONSTRAINT case_research_loans_pkey PRIMARY KEY (loan_no);


--
-- Name: cases cases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cases
    ADD CONSTRAINT cases_pkey PRIMARY KEY (case_no);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (client_no);


--
-- Name: legal_resources legal_resources_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.legal_resources
    ADD CONSTRAINT legal_resources_pkey PRIMARY KEY (resource_no);


--
-- Name: retainer_payments retainer_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retainer_payments
    ADD CONSTRAINT retainer_payments_pkey PRIMARY KEY (payment_no);


--
-- Name: case_research_loans case_research_loans_case_no_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.case_research_loans
    ADD CONSTRAINT case_research_loans_case_no_fkey FOREIGN KEY (case_no) REFERENCES public.cases(case_no);


--
-- Name: case_research_loans case_research_loans_resource_no_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.case_research_loans
    ADD CONSTRAINT case_research_loans_resource_no_fkey FOREIGN KEY (resource_no) REFERENCES public.legal_resources(resource_no);


--
-- Name: cases cases_client_no_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cases
    ADD CONSTRAINT cases_client_no_fkey FOREIGN KEY (client_no) REFERENCES public.clients(client_no);


--
-- Name: retainer_payments retainer_payments_case_no_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retainer_payments
    ADD CONSTRAINT retainer_payments_case_no_fkey FOREIGN KEY (case_no) REFERENCES public.cases(case_no);


--
-- PostgreSQL database dump complete
--

\unrestrict t9i4Q34ATQwCBjGalQczAIAe35baAeFmLcs6k2aLlDbHMSwoExMfwbmshzLONDe

