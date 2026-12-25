import shutil

from playwright.sync_api import sync_playwright


def main():
    chromium = shutil.which("chromium")
    if chromium is None:
        raise SystemExit("Chromium was not found on PATH.")

    with sync_playwright() as p:
        browser = p.chromium.launch(executable_path=chromium, headless=False)
        try:
            page = browser.new_page()
            page.goto("https://www.google.com", wait_until="domcontentloaded")
            print(f"Opened: {page.title()}")
            input("Press Enter to close the browser... ")
        finally:
            browser.close()


if __name__ == "__main__":
    main()
