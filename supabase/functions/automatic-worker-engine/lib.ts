export type TaskInput =
  | { type: "text_cleanup"; text: string }
  | { type: "word_count"; text: string }
  | { type: "csv_summary"; csv: string };

export function runTask(input: TaskInput) {
  if (input.type === "text_cleanup") {
    const text = input.text.normalize("NFC").replace(/\r\n?/g, "\n")
      .split("\n").map((line) => line.replace(/[\t ]+/g, " ").trim()).join("\n")
      .replace(/\n{3,}/g, "\n\n").trim();
    return { type: input.type, result: text, characters: text.length };
  }
  if (input.type === "word_count") {
    const words = input.text.trim().split(/\s+/u).filter(Boolean);
    return { type: input.type, result: { words: words.length, characters: input.text.length } };
  }
  if (input.type === "csv_summary") {
    const rows = parseCsv(input.csv);
    if (rows.length < 2) throw new Error("CSV must contain a header and at least one data row");
    const headers = rows[0].map((v) => v.trim());
    if (headers.some((h) => !h) || new Set(headers).size !== headers.length) throw new Error("CSV headers must be non-empty and unique");
    return { type: input.type, result: {
      columns: headers, data_rows: rows.length - 1,
      empty_cells: rows.slice(1).reduce((sum, row) => sum + headers.length - row.length + row.filter((v) => !v.trim()).length, 0),
      preview: rows.slice(1, 4).map((row) => Object.fromEntries(headers.map((h, i) => [h, row[i] ?? ""]))),
    }};
  }
  throw new Error("Unsupported task type");
}

function parseCsv(source: string): string[][] {
  const rows: string[][] = [];
  let row: string[] = [], field = "", quoted = false;
  for (let i = 0; i < source.length; i++) {
    const ch = source[i];
    if (quoted) {
      if (ch === '"' && source[i + 1] === '"') { field += '"'; i++; }
      else if (ch === '"') quoted = false;
      else field += ch;
    } else if (ch === '"' && field.length === 0) quoted = true;
    else if (ch === ",") { row.push(field); field = ""; }
    else if (ch === "\n") { row.push(field.replace(/\r$/, "")); rows.push(row); row = []; field = ""; }
    else field += ch;
  }
  if (quoted) throw new Error("CSV contains an unterminated quoted field");
  if (field.length || row.length) { row.push(field.replace(/\r$/, "")); rows.push(row); }
  return rows.filter((r) => !(r.length === 1 && r[0] === ""));
}
