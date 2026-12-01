// Wywołania JarvisHelper.app z Node (bot). Helper zapisuje wynik do pliku JSON
// w data/tmp/, a my czekamy na zakończenie `open -W` z limitem czasu.
const fs = require('fs');
const os = require('os');
const path = require('path');
const { execFile } = require('child_process');

const APP = path.join(__dirname, 'JarvisHelper.app');
const TMP_DIR = path.join(__dirname, '..', '..', 'data', 'tmp');
const TIMEOUT_MS = 60 * 1000;

let counter = 0;

function callOnce(op, args) {
  fs.mkdirSync(TMP_DIR, { recursive: true });
  const out = path.join(TMP_DIR, `helper-${process.pid}-${Date.now()}-${counter++}.json`);
  return new Promise((resolve, reject) => {
    execFile(
      'open',
      ['-g', '-j', '-W', '-n', '-a', APP, '--args', op, out, ...args],
      { timeout: TIMEOUT_MS },
      (error) => {
        let raw = null;
        try { raw = fs.readFileSync(out, 'utf8'); } catch (_) { /* brak wyniku */ }
        fs.rm(out, { force: true }, () => {});
        if (raw === null) {
          reject(new Error(error ? `helper kalendarza nie odpowiedział (${error.message.split('\n')[0]})` : 'helper kalendarza nie zapisał wyniku'));
          return;
        }
        let parsed;
        try { parsed = JSON.parse(raw); } catch { reject(new Error('helper kalendarza zwrócił nieczytelny wynik')); return; }
        if (!parsed.ok) { reject(new Error(parsed.error || 'nieznany błąd helpera')); return; }
        resolve(parsed.data);
      }
    );
  });
}

// Jedno ponowienie po krótkiej przerwie: pierwsze wywołanie po starcie systemu
// albo wybudzeniu bywa odrzucone, a kolejne przechodzi.
async function call(op, args = []) {
  try {
    return await callOnce(op, args);
  } catch (err) {
    await new Promise((r) => setTimeout(r, 3000));
    return callOnce(op, args);
  }
}

module.exports = { call };
