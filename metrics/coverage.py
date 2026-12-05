"""Retain each denominator and unknown source coverage separately."""


def coverage(book):
    claims = book["claims"]
    verified = set()
    reviewed = set()
    for query in book["queries"]:
        if query["status"] == "open":
            continue
        groups = query["groups"] + ([query["conclusion_group"]] if query.get("conclusion_group") else [])
        used = {g["claim_id"] for g in groups}
        if query.get("verification", {}).get("verified"):
            verified.update(used)
        if (query.get("review") or {}).get("accepted"):
            reviewed.update(used)
    return {"source": book["coverage"], "indexed_and_read_use_source_denominators": True,
            "registered_claims": len(claims), "claims_in_verified_queries": len(verified),
            "claims_in_accepted_reviews": len(reviewed), "estimated_total_claims": None,
            "expert_reviewed_claims": None}
