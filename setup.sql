-- ============================================================
-- Salon Darou Salam — Configuration base de données Supabase
-- À exécuter dans : SQL Editor > New Query
-- ============================================================

CREATE TABLE IF NOT EXISTS clients (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  nom TEXT NOT NULL,
  telephone TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS cartes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  client_id UUID NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
  numero_carte INTEGER NOT NULL DEFAULT 1,
  date_creation DATE NOT NULL DEFAULT CURRENT_DATE,
  statut TEXT NOT NULL DEFAULT 'active' CHECK (statut IN ('active', 'archivee')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS seances (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  carte_id UUID NOT NULL REFERENCES cartes(id) ON DELETE CASCADE,
  numero_seance INTEGER NOT NULL CHECK (numero_seance BETWEEN 1 AND 20),
  date_seance DATE,
  effectuee BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE (carte_id, numero_seance)
);

-- Désactiver RLS (application mono-utilisateur sans authentification)
ALTER TABLE clients DISABLE ROW LEVEL SECURITY;
ALTER TABLE cartes DISABLE ROW LEVEL SECURITY;
ALTER TABLE seances DISABLE ROW LEVEL SECURITY;

-- Accorder les permissions au rôle public
GRANT ALL ON TABLE clients TO anon, authenticated;
GRANT ALL ON TABLE cartes  TO anon, authenticated;
GRANT ALL ON TABLE seances TO anon, authenticated;
