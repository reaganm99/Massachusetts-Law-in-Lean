"""Recount the public Massachusetts proof register. Uses only the Python standard library."""
import csv
import gzip
import hashlib
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent
BATCH = ROOT / "data"
if not __debug__:
    raise RuntimeError("Run Python without -O")

def rows(path):
    with path.open(encoding="utf-8-sig", newline="") as f:
        yield from csv.DictReader(f)

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def unit(p):
    parts = p.split("/")
    if parts[1] == "const":
        return p
    chapter, = [i for i, part in enumerate(parts) if part.startswith("chapter-")]
    return "/".join(parts[:chapter + 1])

def main():
    snapshot = ROOT / "sources.jsonl.gz"
    assert digest(snapshot) == "c65a2227bc61c4ecb4f1ada7fedcbeee58e6b7d98127c5d23ec60f4726003498"
    inventory = {}
    with gzip.open(snapshot, "rt", encoding="utf-8") as f:
        for i, path, cite, text, h in map(json.loads, f):
            assert str(i) not in inventory
            assert hashlib.sha256(text.encode()).hexdigest() == h
            inventory[str(i)] = (path, cite, bool(text), h)
    assert len(inventory) == 45338
    present = {i for i, row in inventory.items() if row[2]}
    groups = Counter(unit(inventory[i][0]) for i in present)
    assert len(present) == 42986 and len(groups) == 2336
    assert {r["chapter"]:int(r["records"]) for r in rows(BATCH/"coverage.csv")} == groups
    print("Source records", len(inventory), "nonempty", len(present), "groups", len(groups))

    articles = ROOT / "v3"
    generated = list(rows(articles/"checked.csv"))
    assert len(generated) == 364
    assert {articles/r["module"] for r in generated} == set((articles/"Articles").glob("*.lean"))
    for r in generated:
        assert r["status"] == "pass" and digest(articles/r["module"]) == r["sha256"], r["module"]
    assert [sum(int(r[k]) for r in generated) for k in ("articles","entries","candidate","duty_or_ban")] == [42986,500079,315479,182356]
    indexed = set()
    for r in rows(articles/"index.csv"):
        i = r["id"]
        assert inventory[i] == (r["source"], r["cite"], True, r["source_hash"])
        indexed.add(i)
    assert indexed == present
    print("Generated Lean module hashes verified", len(generated))

    expected = [(19, 24, 18, 219, 3479), (428, 478, 366, 234, 3698), (743, 795, 625, 245, 3965), (1057, 1111, 940, 259, 4280), (1383, 1448, 1260, 275, 4603), (1395, 1461, 1274, 276, 4617), (1697, 1776, 1604, 289, 4947), (1970, 2072, 1903, 304, 5247), (2209, 2342, 2188, 318, 5541), (2323, 2546, 2395, 331, 5748), (2323, 2805, 2701, 347, 6054), (2323, 2918, 2910, 360, 6263), (2323, 2929, 3030, 369, 6383), (2324, 2972, 3145, 373, 6498), (2324, 2972, 3145, 384, 6638), (2324, 2972, 3145, 396, 6812), (2324, 2972, 3145, 407, 6977), (2324, 2972, 3145, 421, 7139), (2324, 2972, 3145, 431, 7281), (2324, 2972, 3145, 441, 7367), (2324, 3007, 3245, 448, 7472), (2324, 3098, 3395, 455, 7622), (2324, 3202, 3569, 459, 7796), (2324, 3393, 3782, 463, 8009), (2324, 3622, 4029, 467, 8256), (2324, 3869, 4278, 471, 8505), (2324, 4041, 4503, 475, 8730), (2324, 4228, 4709, 479, 8936), (2324, 4442, 4950, 483, 9177), (2324, 4658, 5182, 488, 9409), (2324, 4877, 5445, 492, 9672), (2324, 5130, 5714, 497, 9941), (2324, 5291, 5890, 501, 10117), (2324, 5452, 6121, 505, 10348), (2324, 6477, 7270, 517, 11497), (2324, 6835, 7751, 523, 11978), (2324, 7111, 8074, 527, 12301), (2324, 8479, 8973, 533, 13200), (2324, 11107, 10061, 539, 14288), (2324, 13559, 11113, 545, 15340), (2324, 16007, 12188, 551, 16415), (2324, 18451, 13463, 557, 17690), (2324, 20977, 14985, 563, 19212), (2324, 22596, 16059, 569, 20286), (2324, 25165, 17578, 575, 21805), (2324, 27749, 19028, 581, 23255), (2324, 29928, 20194, 587, 24421), (2324, 32021, 21249, 593, 25476), (2324, 34319, 22426, 599, 26653), (2324, 36320, 23426, 605, 27653), (2324, 38252, 24409, 611, 28636), (2324, 39562, 25176, 617, 29403), (2324, 40588, 25751, 623, 29978), (2324, 41585, 26436, 629, 30663), (2324, 42050, 26907, 635, 31134), (2324, 42215, 27258, 641, 31485), (2324, 42309, 27521, 647, 31748)]
    for n, target in enumerate(expected, 17):
        data = list(rows(ROOT/"history"/f"batch{n}.csv"))
        for r in data:
            assert r["id"] in present and inventory[r["id"]][0] == r["path"]
            assert (int(r["modules"]), int(r["named_proofs"])) == target[3:]
        result = (len({unit(r["path"]) for r in data}), len({r["id"] for r in data}), len({r["theorem"] for r in data}))
        assert result == target[:3], (n,result)
        print("Batch", n, "groups, linked records, registered theorems", result)
    assert {(r["id"],r["theorem"]) for r in data} == {(r["id"],r["theorem"]) for r in rows(BATCH/"evidence.csv")}
    assert len({(r["id"],r["theorem"]) for r in data}) == 61106

    by_group = {}
    by_proof = {}
    source_lines = {}
    evidence = list(rows(BATCH / "evidence.csv"))
    verified = ROOT / "v5/logs/all/theorems.txt"
    compiled = set(verified.read_text().splitlines()) if verified.exists() else None
    for r in evidence:
        k = r["chapter"]
        assert inventory[r["id"]][3] == r["sha"]
        assert unit(inventory[r["id"]][0]) == k
        assert r["claim"] and r["limit"]
        f = ROOT/"v5"/r["file"]
        if f not in source_lines:
            source_lines[f] = digest(f), f.read_text(encoding="utf-8").splitlines()
        sha, lines = source_lines[f]
        assert r["module_sha"] == sha
        line = lines[int(r["line"])-1].strip()
        assert line.startswith(("theorem ", "lemma ")) and r["theorem"].split(".")[-1] in line
        if compiled is not None:
            assert r["theorem"] in compiled
        by_group.setdefault(k,set()).add(r["theorem"])
        by_proof.setdefault(r["theorem"],set()).add(k)
    assert len(evidence) == 61108 and len(by_proof) == 27521 and len(by_group) == 2324
    status = Counter(single=0, shared=0, pending=0)
    for r in rows(BATCH/"coverage.csv"):
        proofs = by_group.get(r["chapter"],set())
        singles = sum(len(by_proof[p])==1 for p in proofs)
        category = "single" if singles else ("shared" if proofs else "pending")
        assert r["status"] == category and int(r["proofs"]) == len(proofs)
        assert int(r["single"]) == singles
        status[category] += 1
    assert status == {"single":2324,"shared":0,"pending":12}
    all_modules = list((ROOT/"v5").glob("*/*.lean"))
    assert len(all_modules) == 647
    if compiled is not None:
        assert len(compiled)==31748
        module_rows=list(rows(verified.parent/"modules.csv"))
        assert len(module_rows)==len(all_modules)
        for r in module_rows:
            assert digest(ROOT/"v5"/r["folder"]/r["module"]) == r["sha256"]
        print("Verified all registered names against the local Lean build.")
    import re
    addenda = {}
    document_keys = set()
    for path in all_modules:
        source = path.read_text(encoding="utf-8")
        for hit in re.finditer(r"^--% (.*)\ntheorem (\w+)", source, re.M):
            key, cite, claim, limit = map(str.strip, hit[1].split("|"))
            assert key and cite and claim and limit
            document_keys.add(key)
            name = re.findall(r"^namespace (\S+)", source[:hit.start()], re.M)[-1] + "." + hit[2]
            assert name not in addenda and name not in by_proof
            if compiled is not None:
                assert name in compiled
            addenda[name] = key
    assert len(document_keys) == 609 and len(addenda) == 874
    guide = (ROOT / "PROGRESS.md").read_text(encoding="utf-8")
    originals = re.findall(r"^([a-f0-9]{64})  (m[0-9-]+|m940-ext88-96)$", guide, re.M)
    assert len(originals) == len(set(h for h,k in originals)) == len(document_keys)
    assert {k for h,k in originals} == document_keys
    print("Additional regulatory files and linked theorems", len(document_keys), len(addenda))
    print("Coverage", dict(status), "evidence rows", len(evidence))

if __name__ == "__main__":
    main()
