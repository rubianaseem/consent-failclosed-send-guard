-- compiled from audience_spec.json (spec_sha256 46e33a57d474d2ae997195e091894077c6ba3b17d6792d03e3631267ae59f44f)
-- params: ["GB", "IE", "marketing_ops", "revops"]
SELECT c.contact_id
FROM contacts c
LEFT JOIN companies co ON co.company_id = c.company_id
WHERE c.country IN (?, ?)
  AND c.persona IN (?, ?)
ORDER BY c.contact_id
