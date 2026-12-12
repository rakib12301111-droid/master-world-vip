import { assertEquals, assertThrows } from "https://deno.land/std@0.224.0/assert/mod.ts";
import { runTask } from "./lib.ts";
Deno.test("text cleanup normalizes whitespace and blank lines", () => {
  const result = runTask({ type: "text_cleanup", text: "  Hello   world  \r\n\r\n\r\n Next " });
  assertEquals(result.type, "text_cleanup");
  if (result.type === "text_cleanup") assertEquals(result.result, "Hello world\n\nNext");
});
Deno.test("word count handles Bangla and Unicode whitespace", () => {
  const result = runTask({ type: "word_count", text: "বাংলা  test\nworld" });
  assertEquals(result.type, "word_count");
  if (result.type === "word_count") assertEquals(result.result.words, 3);
});
Deno.test("CSV summary reports row count and preview", () => {
  const result = runTask({ type: "csv_summary", csv: 'name,city\n"A, B",Dhaka\nRafi,Chattogram' });
  assertEquals(result.type, "csv_summary");
  if (result.type === "csv_summary") {
    assertEquals(result.result.data_rows, 2);
    assertEquals(result.result.preview[0].name, "A, B");
  }
});
Deno.test("CSV rejects malformed quoted data", () => {
  assertThrows(() => runTask({ type: "csv_summary", csv: 'name\n"broken' }));
});
