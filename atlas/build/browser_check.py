"""Replay representative interactions against a running local Atlas."""
import json
import os
from pathlib import Path
from playwright.sync_api import sync_playwright
from .lean_export import ROOT


def main():
    endpoint = os.environ.get("ATLAS_TEST_URL", "http://127.0.0.1:8765")
    shots = ROOT / "reports/V2/screenshots"
    shots.mkdir(parents=True, exist_ok=True)
    checks = []
    with sync_playwright() as runtime:
        browser = runtime.chromium.launch(channel="msedge", headless=True)
        page = browser.new_page(viewport={"width": 1540, "height": 1050}, accept_downloads=True)
        errors = []
        page.on("pageerror", lambda error: errors.append(str(error)))
        page.goto(endpoint)
        page.wait_for_function("window.atlas && atlas.cy.nodes().length > 0")
        checks.append("local HTTP, whole-book overview")
        page.screenshot(path=str(shots / "01-overview.png"))
        page.locator("#features button").first.click()
        page.locator("#inspect-tabs button").get_by_text("复核", exact=True).click()
        assert "复核否决" in page.locator("#inspect").inner_text()
        assert page.evaluate("atlas.cy.edges().filter(e=>e.data('target').startsWith('q:')).length") >= 3
        page.screenshot(path=str(shots / "02-conflict-original.png"))
        checks.append("multi-premise conflict hyperedge and rejected source link")
        page.locator("#variant").select_option("repair")
        assert "Lean 通过" in page.locator("#inspect").inner_text()
        assert "SAT" not in page.locator("#inspect h3").inner_text() or "相容" in page.locator("#inspect").inner_text()
        page.screenshot(path=str(shots / "03-conflict-repaired.png"))
        checks.append("same conflict case toggles to V1 repair")
        page.locator("#book").select_option("mao")
        page.locator("#features button").first.click()
        page.locator("#ancestors").click()
        assert page.evaluate("atlas.cy.nodes('.dim').length") >= 1
        page.locator("#descendants").click()
        assert page.evaluate("atlas.cy.nodes('.dim').length") >= 1
        page.locator("#views button").get_by_text("Lean 证明", exact=True).click()
        assert page.locator("#inspect pre").count() >= 1
        assert page.locator("#inspect summary").get_by_text("Lean 战术目标", exact=False).count() >= 1
        assert page.evaluate("atlas.cy.edges().length") > 0
        page.locator("#views button").get_by_text("声明依赖", exact=True).click()
        assert page.evaluate("atlas.cy.edges().every(e=>e.data('type')==='statement')")
        page.screenshot(path=str(shots / "04-lean-dependencies.png"))
        checks.append("upstream/downstream and statement/term dependency toggle")
        page.locator("#book").select_option("micro")
        page.locator("#features button").filter(has_text="离散最优").click()
        assert "离散最优" in page.locator("#inspect").inner_text()
        page.locator("#inspect-tabs button").get_by_text("指标", exact=True).click()
        picker = page.locator("#inspect select")
        assert picker.count() == 1
        picker.select_option("1")
        assert "shapley" in page.locator("#inspect pre").last.inner_text()
        page.locator("#views button").get_by_text("命题影响", exact=True).click()
        assert page.evaluate("atlas.cy.nodes().length") > 0
        page.screenshot(path=str(shots / "06-influence-and-metrics.png"))
        checks.append("scope repair picker, Shapley display, ranked influence graph")
        page.locator("#features button").filter(has_text="离散最优").click()
        page.locator("#lang").click()
        assert page.locator("html").get_attribute("lang") == "en"
        page.locator("#filter").select_option("open")
        assert page.evaluate("atlas.cy.nodes().length") == 0
        page.locator("#filter").select_option("every")
        for ext in ("SVG", "PNG", "JSON", "HTML"):
            with page.expect_download() as info:
                page.locator("#export").select_option(ext)
            download = info.value
            target = download.path()
            assert target and Path(target).stat().st_size > 60
            signature = Path(target).read_bytes()[:80]
            assert signature.lstrip().startswith({"SVG":b"<svg","PNG":b"\x89PNG","JSON":b"{","HTML":b"<!doctype"}[ext])
            checks.append(f"{ext} export")
        page.set_viewport_size({"width": 420, "height": 900})
        page.locator("#lang").click()
        assert page.evaluate("document.documentElement.scrollWidth <= innerWidth")
        page.screenshot(path=str(shots / "05-mobile.png"), full_page=True)
        offline = browser.new_context(offline=True)
        for name in ("capital", "mao", "hayek", "micro"):
            file_page = offline.new_page()
            file_page.goto((ROOT / "atlas/site" / f"{name}.html").as_uri())
            file_page.wait_for_function("window.atlas && atlas.cy.nodes().length > 0")
            file_page.locator("#features button").first.click()
            assert file_page.evaluate("atlas.cy.nodes().length") > 1
            file_page.close()
            checks.append(f"{name}: offline file without network")
        assert not errors, errors
        print(json.dumps(checks, ensure_ascii=False))
        (ROOT / "reports/V2/browser-checks.json").write_text(json.dumps(checks, indent=2), encoding="utf-8")
        browser.close()


if __name__ == "__main__":
    main()
