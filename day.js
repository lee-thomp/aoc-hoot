(() => {
  const form = document.querySelector("#solution-form");
  const input = document.querySelector("#puzzle-input");
  const part1 = document.querySelector("#part-1");
  const part2 = document.querySelector("#part-2");
  const status = document.querySelector("#status");
  const button = form.querySelector("button");
  const wasmURL = new URL(form.dataset.wasm, document.baseURI);
  let solvers;
  const displayValue = (value) =>
    value instanceof MutableString ? value.reflector.string_value(value) : value;

  input.addEventListener("keydown", (event) => {
    if (event.ctrlKey && event.key === "Enter") {
      event.preventDefault();
      if (!button.disabled) form.requestSubmit();
    }
  });

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    button.disabled = true;
    status.textContent = "Calculating…";
    part1.textContent = "";
    part2.textContent = "";

    try {
      solvers ??= Scheme.load_main(wasmURL.href, {
        reflect_wasm_dir: ".."
      });
      const [solve] = await solvers;
      part1.textContent = displayValue(solve.call(form.dataset.day, 1, input.value)[0]);
      part2.textContent = displayValue(solve.call(form.dataset.day, 2, input.value)[0]);
      status.textContent = "";
    } catch (error) {
      status.textContent = `Could not calculate: ${error.message}`;
    } finally {
      button.disabled = false;
    }
  });
})();
